# Yang–Mills mass gap

The documents, section by section, in the order to read them. Those already written link to their pages; the others are stubs, to be written.

## Where does the proof use three spatial coordinates?

The wave has a value at every event. Imagine watching it pass a window. The energy at the window can rise and fall. To find the energy of the whole wave at noon, we add up what is everywhere **at noon**. We can repeat the calculation at one o’clock. Adding both answers would count the same freely evolving wave twice.

| Where to look | What happens to time |
| --- | --- |
| [1.1 · Where, when and what](docs/where-when-what-geometry/where-when-what-geometry.html#overview-three) | The first density integral in the overview suppresses the common time. Written out, it is an integral of the spatial profile at a chosen time. |
| [1.2 · The standing profile](docs/spin-paths-and-mass/spin-paths-and-mass.html#eq8) | The rest-frame ball in equations 8–10 is a spatial region at one time. The normalization belongs to that slice. |
| [8.16 · The wave and its initial data](docs/yang-mills-bridge/length-to-mass.html#spacetime-math) | Projection integrates the internal coordinates. It leaves a field on spacetime. The spatial Fourier transform takes the field and its rate of change at one time. They determine its evolution. |
| [8.16 · At one event](docs/yang-mills-bridge/length-to-mass.html#local-floor) | At X = (x, y, z, ct), the internal gradient energy bounds the energy density from below in terms of the local colour amplitude. The bound can vanish at a node. |
| [11.2 · The complete wave](docs/three-objects/02-object-geometry.html#spacetime) and [11.10 · The grain](docs/three-objects/10-granularity-the-grain.html#colour-floor) | A complete free wave keeps its energy from one slice to the next. A minimum action for the whole wave alone says little about how much of it occupies the changing modes. |
| [11.16 · What the observer receives](docs/three-objects/16-exists-and-observed.html#visibility) | Compare the share of the emitted energy the receiver needs with the share that arrives. [Test whether one falling curve fits a set of readings](docs/three-objects/16-exists-and-observed.html#ratio-test). |

**What changes with the event?** In the free, electrically neutral scalar model with the stated symmetric metric and unit inertia, the colour part of the wave gives the local bound below. Subtract the colour average to get Φ_col. The norm squares that remainder and integrates only over the internal space.

$$u(X) \geq \frac{3v^2}{2R_C^2}\,\lVert\Phi_{\rm col}(X,\cdot)\rVert^2.$$

**What stays the same?** For a complete packet with action at least ℏ and spectral support above the lowest neutral colour frequency, the whole-wave energy satisfies

$$E(t)=\int_{\mathbb R^3} u(\mathbf x,t)\,d^3x \geq \hbar\sqrt{3}\,v/R_C.$$

[Section 8.16](docs/yang-mills-bridge/length-to-mass.html#spacetime-physics) gives the conditions that force this spectral restriction and a separate proof of the energy bound. The local inequality alone cannot supply a nonzero minimum at every event. The colour-independent sector can carry arbitrarily low frequencies. The construction of interacting four-dimensional Yang–Mills theory remains open.

### How much energy has to reach the observer?

**What we observe is only a subset of what exists.** A permitted wave might never be produced. A wave that forms can escape a particular detector. The mass gap concerns every physical excitation in the specified theory, including those that escape detection. [Section 11.16](docs/three-objects/16-exists-and-observed.html) separates the thresholds.

A photon leaves with 10.2 eV. At a redshift of 3 it brings a quarter of that energy to a pair of hydrogen receivers. The first needs a third to free its electron. The second needs about 15%. Only the second can use this photon to free its electron. The preparation of the receiver changes the share it needs.

- [The two fractions](docs/what-is-a-photon/what-is-a-photon.html#energy-ratios) are the required share η = ε / E and the arriving share s = E_received / E. Here E is the energy sent in the signal. The observer supplies part of the cost, leaving ε for the incoming photon.
- [Find the limiting ratio](docs/three-objects/16-exists-and-observed.html#threshold-scan) by varying the receiver's threshold at a fixed location and time. In an ideal continuous scan of energy eligibility, the last passing setting gives η_edge = s. With real counts we need a calibrated response and repeated measurements.
- [Hold the distance fixed](docs/dark-frequencies/dark-frequencies.html#fixed-distance) and change the motion of the emitter. A single distance law requires us to control these other influences. The four-dimensional colour calculation and the receiver experiment answer different questions.

## Section 1: Our Geometry

### Narrative

1.0. **Our Geometry.** [Overview](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/all-possible-paths/all-possible-paths.html) · [Numerical specification](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/all-possible-paths/geometry-specification.html) · [Derivation](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/all-possible-paths/geometry-derivation.html) · [Lean foundations](https://github.com/ChrisBergstromBeamish/lean-proofs/blob/c90dc3cac473e38d149aaca35ebacbf07ed1cfb8/proof-chains/PREMISES.md#our-geometry)

Chris’s earlier article, [A particle takes all possible paths](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/all-possible-paths/paths-and-interference.html), follows the interference argument in detail.

1.1. **Where, when and what.** *Written by Chris:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/where-when-what-geometry/where-when-what-geometry.html).

1.2. **Spin, paths and mass: how much of a particle is here?** *Research article:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/spin-paths-and-mass/spin-paths-and-mass.html). Verification code: [verify_wave_models.py](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/standing-waves-and-schrodinger/verify_wave_models.py).

1.3. **The Schrödinger test: does the wave obey Schrödinger’s equation?** *Research article:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/the-schrodinger-test/the-schrodinger-test.html). Verification code: [verify_wave_models.py](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/standing-waves-and-schrodinger/verify_wave_models.py).

1.4. **Why the wave is squared: from all possible paths to gravity.** *Research article:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/why-the-wave-is-squared/why-the-wave-is-squared.html).

1.5. **Granularity: which differences can a detector resolve?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/granularity/granularity.html).

### Math

1.1. **The Geometry.** 16D Geometry: the numerical specification of where, when, charge, spin and color. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/11.1_the_geometry.html).

1.2. **Granularity.** Granularity: the numerical specification. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/11.2_granularity.html).

1.3. **The Collapse.** The Collapse: the numerical specification. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/11.3_the_collapse.html).

1.4. **Fixing the Geometry.** Fixing the Geometry: the anchors and values of its three internal scales. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/geometry-fixing.html).

1.5. **Schrödinger Derivation.** Every particle's standing wave is the interference pattern of all its paths, so every two of them overlap the way gravity needs. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/schrodinger-derivation.html).

1.6. **Premises.** The premises of the Geometry, Granularity and the Collapse, each in plain words with its math, and the fundamental units of measurement. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/our-geometry-premises.html).

## Section 2: Internal Spaces

### Narrative

2.0. **Summary.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/the-geometry-inside-a-particle/the-geometry-inside-a-particle.html).

2.1. **The Geometry Inside a Particle.** The summary (2.0) is this article, Internal Spaces · Article 01: [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/the-geometry-inside-a-particle/the-geometry-inside-a-particle.html).

2.2. **The First Internal Space — Charge and Light.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/charge-and-light/charge-and-light.html).

2.3. **The Second Internal Space — Spin and the Weak Interaction.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/spin-and-the-weak-interaction/spin-and-the-weak-interaction.html).

2.4. **The Third Internal Space — Colour and the Strong Interaction.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/colour-and-the-strong-interaction/colour-and-the-strong-interaction.html).

2.5. **The Quark Test: can one wave carry charge, spin and colour?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/the-quark-test/the-quark-test.html).

2.6. **Reconstructing a Quark: can we build the up and down quarks before looking up their charges?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/reconstructing-a-quark/reconstructing-a-quark.html).

The supporting documents of 2.5 and 2.6 (the Markdown versions, the claim registers, the Lean checks, the reproduction script, its output and the checksums): [references/quark-articles-review/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/references/quark-articles-review).

2.7. **Photon: what is a photon?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/what-is-a-photon/what-is-a-photon.html).

### Math

2.1. **Charge.** Numerical specification of the internal charge circle, its allowed wavelengths, frequencies and packet action. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/internal-spaces/charge.html).

2.2. **Spin.** Numerical specification of the internal spin space, its allowed wavelengths, frequencies and packet action. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/internal-spaces/spin.html).

2.3. **Color.** Numerical specification of the internal color space, its allowed wavelengths, frequencies and packet action. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/internal-spaces/color.html).

2.4. **Premises.** The linked turns fix which modes fit. A wave law sets their frequencies. The model fixes the electric scale at e/3 per winding. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/internal-spaces/premises.html).

2.5. **InternalSpaces.lean.** The Lean proof behind the linked returns of 2.1 to 2.3: which waves the Geometry keeps, and charge in whole units of e when colour's triality is a multiple of 3, a third of e off otherwise. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/internal-spaces/internal-spaces-lean.html).

2.6. **AI review.** Claude's notes on InternalSpaces.lean (2.5): how we know 2.4 lists every premise. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/internal-spaces/ai-review.html).

## Section 3: Antimatter

### Narrative

3.1. **Why Nature Uses Imaginary Numbers.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/01.html).

3.2. **The Geometry of a Quarter Turn.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/02.html).

3.3. **The Complete State of a Standing Wave.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/03.html).

3.4. **The Schrödinger Equation from Real Waves.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/04.html).

3.5. **The Meaning of Negative Energy.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/05.html).

3.6. **Matter and Antimatter — Opposite Internal Rotations.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/06.html).

3.7. **Annihilation and Pair Production.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/07.html).

3.8. **The Antimatter Test.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/08.html).

A reader’s guide to Sections 2 and 3: [START-HERE](https://chrisbergstrombeamish.github.io/yang-mass-gap/START-HERE.html). Their verification files: [verification/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/verification); the checksums of this edition: [SHA256SUMS](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/SHA256SUMS).

## Section 4: Quark Reconstruction

### Math

4.0. **Six quarks.** Fitted levels, right-column shares, whole-packet loop totals and mass ratios of the six. Open a quark for its numerical specification. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/quark-reconstruction/index.html).

4.1. **Quark reconstruction.** The numerical specification of the down and up candidates' template. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/quark-reconstruction/quark-reconstruction-template.html).

4.2. **Up quark.** The up candidate's numerical specification. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/quark-reconstruction/up-quark.html).

4.3. **Down quark.** The down candidate's numerical specification. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/quark-reconstruction/down-quark.html).

4.4. **Charm quark.** The charm candidate's numerical specification. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/quark-reconstruction/charm-quark.html).

4.5. **Strange quark.** The strange candidate's numerical specification. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/quark-reconstruction/strange-quark.html).

4.6. **Top quark.** The top candidate's numerical specification. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/quark-reconstruction/top-quark.html).

4.7. **Bottom quark.** The bottom candidate's numerical specification. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/quark-reconstruction/bottom-quark.html).

4.8. **Premises.** What the quark pages take as given, sorted into the groups of 1.6 and 2.4. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/quark-reconstruction/premises.html).

## Section 5: Standard Model

Particle Reconstruction, seven linked articles.

5.0. **Why three generations? Why can the simplest waves have such different masses?** *A 10–15 minute introduction:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/index.html).

5.1. **Can one geometry explain the quark generations?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Particle-Reconstruction.html).

5.2. **Which particles does the geometry allow?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Particle-Constraints.html).

5.3. **Lepton frequencies and lengths.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Lepton-Frequencies-and-Lengths.html).

5.4. **Six quarks on one internal space.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Six-Quarks.html).

5.5. **The bosons and the Higgs field.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Bosons-and-the-Higgs.html).

5.6. **Reconstructing the Standard Model.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Standard-Model-Reconstruction.html).

The numerical benchmarks (Inputs.json), Run-checks.py and the 20 check scripts of Articles 5.3 to 5.6 (Checks/): [docs/particle-reconstruction/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/particle-reconstruction).

## Section 6: From Quarks to New Particles

6.0. **Where do all the extra particles come from?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/index.html).

6.1. **What can the simplest waves make together?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Combining-Quarks.html).

6.2. **Same quarks, different particles.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Same-Quarks-Different-Particles.html).

6.3. **How do we know a short-lived particle existed?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Reconstructing-a-Resonance.html).

6.4. **Can wave overlap explain a mass difference?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Overlap-and-Mass.html).

6.5. **The three doubly charmed baryons.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Doubly-Charmed-Baryons.html).

6.6. **Four quarks, five quarks, or two hadrons together?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Exotic-Hadrons.html).

6.7. **Could a quark itself vibrate differently?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Internal-Excitations.html).

6.8. **A particle to look for.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/The-Spin-Partner-Test.html).

The calculation checks of Section 6 (Check-the-calculations.py): [docs/from-quarks-to-new-particles/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/from-quarks-to-new-particles).

## Section 7: Forces

### Narrative

7.1. **Four forces, three internal spaces.** [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/forces/four-force-overlaps.html).

7.2. **Gravity from overlaps: why does gravity grow stronger as two bodies approach, then fall to zero when their centres coincide?** *Research article:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/gravity-from-overlaps/gravity-from-overlaps.html).

### Math

7.1. **Gravity.** Gravity from the 16D overlap: joint modes, finite overlap, physical volume, collapse probabilities and motion of the wave centre. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/gravity.html).

7.2. **Four force reconstructions.** [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/forces/index.html).

7.3. **Gravity reconstruction.** [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/forces/gravity-reconstruction.html).

7.4. **Electromagnetic reconstruction.** [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/forces/electromagnetic-reconstruction.html).

7.5. **Weak reconstruction.** [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/forces/weak-reconstruction.html).

7.6. **Strong reconstruction.** [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/forces/strong-reconstruction.html).

7.7. **Prompt.** The master prompt for rebuilding the four force reconstructions. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/forces/prompt.html).

## Section 8: Dark Matter

**Which numbers can we borrow?** Galaxy images and the microwave sky constrain the theory. Converting them to a cluster mass or a cosmic density uses additional equations. [Section 8.8](docs/bullet-cluster/bullet-cluster.html) keeps the reconstructed mass conditional. [Section 8.9](docs/dark-matter-abundance/dark-matter-abundance.html) uses the Planck fit as an example and explains what needs a new calculation.

8.0e. **A dark wave that stays with its galaxy** What holds it, what sets its rest frequency, and the orbit speeds it gives in 147 galaxies. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-overview/waves-that-stay.html).

### Narrative

8.0. **What crossed the Bullet Cluster?** The introductory guide. A guide to the geometry, from a silent receiver to a collision between two clusters of galaxies. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-overview/dark-matter-overview.html).

8.1. **Curvature with no “what”** What must stay empty, and which receivers would have to remain silent? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter/dark-matter.html).

8.2. **Can a frequency be dark?** Change a spring without changing the note. Watch a detector begin to respond. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-frequencies/dark-frequencies.html).

8.3. **The unit-ring experiment** Three journeys, three counters and a photon that can bounce without being absorbed. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/toy-example/toy-example.html).

8.4. **Can a photon ride on a dark wave?** Two boxes and an opaque screen test whether missing light can come back. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/what-a-photon-is/what-a-photon-is.html).

8.5. **How can a wave with no “what” have mass?** Move every point together. What pulls it back, and what would a small push measure? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-inertia/dark-matter-inertia.html).

8.5a. **Can a wave supply its own restoring force?** Companion to 8.5. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-restoring-force/dark-matter-restoring-force.html).

8.6. **Can curvature sustain itself?** A finite cloud, an empty cavity and the difference between a pull and a source. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-source/dark-matter-source.html).

8.7. **When does a dark wave clump?** Follow a ripple, then ask how much of an isolated cloud must stay together. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-sits-still/dark-matter-sits-still.html).

8.8. **Two circles in the Bullet Cluster** Weigh the gas and trace the bending of light in the same two patches of sky. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/bullet-cluster/bullet-cluster.html).

8.9. **How much dark matter could there be?** Find the initial displacement that a chosen density requires, then put the fitted model to a new test. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-abundance/dark-matter-abundance.html).

8.10. **Does a dark wave change the Yang–Mills gap?** Two coupled notes show why a barely audible excitation can matter to a spectral gap. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-admissible/dark-matter-admissible.html).

More in this section: [Waves that fit](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/waves-that-fit/waves-that-fit.html) · [Three resonant frequencies](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-resonant-frequencies/three-resonant-frequencies.html) · [A return through space and time](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/paths-through-where-and-when/paths-through-where-and-when.html) · [Quantum tunnelling](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/quantum-tunnelling/quantum-tunnelling.html) · [Black body radiation](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/black-body-radiation/black-body-radiation.html) · [A larger internal space](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/larger-internal-space/larger-internal-space.html)

The calculations of Section 8 (the Python checks, the Lean files and their results): [references/dark-matter-checks/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/references/dark-matter-checks).

### Math

8.0. **Overview.** An outline of Section 8, Dark Matter: what dark matter is, the set argument, and where each part is. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/dark-matter-math-overview.html).

8.1. **Dark Matter.** Dark matter in 16D, overlap and direct observation: a conditional classification with a finite example and integral support test. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/dark-matter.html).

8.2. **Observation.** Observation in 16D: two routes to a standing wave. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/observation.html).

8.3. **ObservationDark16D.lean.** The Lean source of 8.1 Dark Matter and 8.2 Observation. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/observation-dark-16d-lean.html).

8.4. **Premises.** Every premise the dark matter Lean chain still takes as given, written so that each can be closed. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/dark-matter-premises.html).

8.5. **AI review.** Claude's notes on the dark matter Lean chain: how we know 8.4 lists every premise. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/dark-matter-ai-review.html).

## Section 9: Cosmology and the Big Bang

**Our Big Bang need not be the day the universe began.** Imagine two receivers listening to the same beacons. In our example one can reach 66.67 years into the past and the other 69.93. An earlier history could leave both readings unchanged. What we observe is only a subset of what exists.

We use “our Big Bang” for the proposed beginning of the history we can recover. Why would a physical beginning fall exactly at a limit we can move by changing a receiver? That coincidence could be very unlikely if the receiver’s limit were chosen independently and evenly across a wide range of dates. The model gives no odds for the first flash we actually detect. [See the example and its limits](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/79.html).

### Narrative

9.0. **How far back can we see?** Twelve illustrated articles on light, the causal boundary and the proposed beginning of an observer’s history. Each article has a plain explanation, the physics, the mathematics and an open question. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/index.html).

9.1. **What can the observer catch?** The first atom needs a third of the photon’s starting energy. The second needs about 15%. If a quarter arrives, only the second can free its electron. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/77.html).

9.2. **Does the redshift stretch clocks too?** If recession stretches the wave crests, it also stretches the time between flashes. Throwing away dim signals cannot do that on its own. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/78.html).

9.3. **Whose beginning is it?** The first flash we can recover can be younger than the universe. What would make the two dates coincide? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/79.html).

9.4. **What still acts outside the view?** A photon our detector misses can still warm something nearby. The heat can tell us about the flash long after the light is gone. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/80.html).

9.5. **What happens when we add time to a sphere?** Give one year the same weight as one light-year. A sphere in four dimensions then gives us a smaller ball of space at each earlier date. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/81.html).

9.6. **Can the view grow faster than light?** The first few slices widen faster than light. To measure the growth of our actual view, we have to draw it again at a later date. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/82.html).

9.7. **Why does the earlier sample look hotter?** Keep the light source steady. As lower energies enter the sample, its average can fall even when the source stays at the same temperature. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/83.html).

9.8. **When does the whole universe enter the view?** Try to recover every source on a list made independently. Even if we find them all, another source could be missing from both lists. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/84.html).

9.9. **What does a distant thermometer see?** A molecule responds to the radiation around it. Changing our telescope cannot change the light that already reached the molecule. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/85.html).

9.10. **Where do the light elements come from?** Selecting different light can change which atoms we count. Making the nuclei in the first place requires an actual physical process. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/86.html).

9.11. **Do colours, rulers and clocks agree?** A successful explanation must give the right colours, the right time between flashes and the right apparent shape of the same ruler. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/87.html).

9.12. **Can two histories agree where they overlap?** Two observers can see different amounts of the past and still agree on the signals they share. That agreement gives us a direct test. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/88.html).

Read the open questions in two groups. [Redshift and curvature](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/Redshift-and-Curvature-Gaps.html) covers the paths, clocks and distances. [Other gaps](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/Other-Gaps.html) covers the assumptions and tests that remain beyond that calculation.

[Overview and interactive examples](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/Big-Bang-and-Visibility.html) · [Inherited gaps removed or narrowed](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/Inherited-Gaps.html) · [Observation audit and open questions](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/Visibility-and-Open-Questions.html) · [Article plan](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/cosmology/Cosmology-Article-Plan.md) · [Reading guide](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/cosmology/Reading-Guide.md)

The calculation checks of Section 9 (Check-Examples.py): [docs/cosmology/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/cosmology).

### Math

9.1. **The Big Bang.** The first observable slices, their apparent expansion and their temperature threshold. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/big-bang.html).

## Section 10: Relativity

10.0. **Special Relativity: Overview.** What 10.1 Special Relativity does, in plain words, and how to read it. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/special-relativity-overview.html).

10.1. **Special Relativity.** 16D metric, clock ratios, frame transformations, force simultaneity and complete energy readings. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/special-relativity.html).

10.1a. **Special Relativity: Premises.** What 10.1 Special Relativity takes as given: the real gaps first, then what is commonly accepted. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/special-relativity-premises.html).

10.2. **General Relativity.** 16D metric, curvature, clock ratios and wave propagation. Two independent rates recover the clock and volume. Includes a consistency test for correlated packets. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/relativity.html).

10.2a. **General Relativity: Derivation.** The two definitions of conservation, where they agree, and general relativity derived from ours in 16D and 4D, with the textbook compared separately. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/relativity-derivation.html).

10.2b. **General Relativity: Lean Proof Chain.** The premises, the chain and the Lean theorem behind each step of 10.2a. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/relativity-lean.html).

10.2c. **The Test of Conservation.** Our test and Einstein’s, what each can show, and where his allows the total energy to change. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/conservation-test.html).

10.2d. **Forces Have to be Instantaneous.** From four stated premises: a late force creates energy and momentum. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/instantaneous-forces.html).

10.2e. **Schwarzschild’s Solution.** The full solution in compact form and in his own variables, and where its one constant belongs. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/schwarzschild-solution.html).

10.2f. **Worked Example: Two High-Redshift Observations.** Two observed redshifts against 𝓜/f, Schwarzschild’s solution and one fixed number. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/high-redshift.html).

10.2g. **Moving Bodies.** The conservation test in a discrete universe, one step at a time: passing readers, a causal boundary that moves through an object, and a step that conserves energy and momentum. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/moving-bodies.html).

10.2h. **Deriving Relativity from the Schrödinger Wave Function.** The clocks, the rulers, the motion and the curvature from the 16D wave equation and the conservation of energy, with the gaps listed. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/relativity-from-schrodinger.html).

10.3. **Calculating Events Outside the Causal Boundary.** Intermediate frames, the signed clock and radial photon momentum through a regular coordinate chart. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/intermediate-frames.html).

10.3a. **Outside the Causal Boundary: Derivation.** A worked example, then the conversion between frames across a causal boundary. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/intermediate-frames-derivation.html).

10.3b. **What Comes After Infinity.** A photon past the edge on A’s clock: infinite time, two places at one time and two solutions. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/after-infinity.html).

10.3c. **Outside the Causal Boundary: Lean Proof Chain.** The premises, the chain and the Lean theorem behind each step of 10.3a and 10.3b. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/intermediate-frames-lean.html).

10.4. **No Shared Causal Boundary.** Receiver-dependent causal reach on the 16D geometry. The grain, two matched crests, the possible domain over all times and four numerical examples. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/causal-boundary.html).

10.5. **A shared tick.** Common action, joint selections, moving boundaries and the proposed tick interval. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/shared-tick.html).

10.6. **Moving geometry.** Reconstruct the local clock and six spatial coefficients from one packet. Includes a moving example and a counterexample. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/moving-geometry.html).

10.7. **The Grain.** One more constraint: the grain changes its dimensions while preserving its action. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/constraints/the-grain.html).

## The Yang–Mills mass gap (in Lean Proofs, 12.1)

**Standing colour waves and the mass gap.** The first five parts are a 15-minute guide for a high school physics teacher. Part six links to the technical articles. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/index.html).

[The spacetime calculation](docs/yang-mills-bridge/length-to-mass.html#spacetime-plain) follows the wave at each event and derives a sharp lower energy edge in the restricted free model. Articles 8.22 to 8.25 prove information loss for specific observations and give examples of faithful descriptions. The underlying four-dimensional existence and mass gap problem remains open.

- The cover letter: [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/Cover-Letter.html) ([one-page PDF](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/Cover-Letter.pdf)).
- The technical articles: [the technical index](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/index.html#articles).
- The mathematical checks, code and run logs: [the verification page](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/verification.html).
- 8.8, the supplement: [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/supplement/The-Whole-Wave-and-the-Mass-Gap.html). The original 8.1 to 8.7 and their own introduction: [the earlier folder](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/earlier/index.html).
- The whole edition, with its checksums (SHA256SUMS): [docs/yang-mills-bridge/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/yang-mills-bridge).

## Section 11: Constraints

The 16D constraints, one page for each file.

11.1. **16D-Constraints.html** 16D constraints on a complete packet and a single global update. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/constraints/numerical-specification.html).

11.2. **16D-Constraints.json** The specification as data: its definitions and its review of C001 through C300. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/constraints/numerical-specification-json.html).

11.3. **Check-Results.json** The expected run of check_spec.py: 35 checks, all passed. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/constraints/check-results-json.html).

11.4. **check_spec.py** Finite consistency checks for 16D-Constraints.json, for Python 3.10 or newer, standard library only. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/constraints/check-spec-py.html).

## Section 12: Lean Proofs

The Mass Gap, and one page for what the proofs still take as given; Gravity is 7.1, in Section 7, Forces. [The Lean files](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/lean-proofs/lean).

12.1. **The Mass Gap.** Standing colour waves and the mass gap: a 15-minute guide, then the technical articles. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/index.html).

12.2. **Premises.** What the three proofs still take as given, in one place. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/premises.html).

## Section 13: Tensors

Tensors on our 16 D Geometry, one page each.

13.1. **Maxwell.** The 16D electromagnetic tensor, its numerical specification: a calibrated projection, two closure identities and two independent source comparisons. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/maxwell.html).

13.2. **Navier–Stokes.** Navier–Stokes in 16D, derivation and projection: material assumptions and exact projection to four dimensions. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes.html).

13.3. **Schrödinger.** Schrödinger on the 16D geometry, derivation and numerical specification: exact evolution, the local coefficient tensor, spectral error and the standing-mode limit. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/schrodinger.html).

13.4. **Gravity.** Gravity from the 16D overlap, in Forces as 7.1. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/lean-proofs/gravity.html).

13.5. **Ten Laws Can’t Settle Navier–Stokes. Here’s What’s Missing.** What ten laws of fluids can’t settle, exactly what’s missing, a fluid that’s solved, and what’s still open. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-unsolved.html). [For reviewers, AI or human: all six pages in one file, with instructions](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md).

13.5a. **How Many Zeros? The Proofs.** Ten laws of a fluid leave the number of its breakdowns open, and the fact that would settle it: every proof. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-zeros.html).

13.5b. **Our Own Fluid Stays Smooth: The Proof.** A fluid of particles that never reach the speed of light stays smooth for all time: the whole proof. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-own-fluid.html).

13.5c. **Eleven Ways In: The Math.** Eleven ways we tried, with the statement, the proof and the place where each one stops. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-attempts.html).

13.5d. **A Top Speed and a Smallest Size.** Give a fluid a top speed or a smallest size, and it can’t break down. What’s undecidable without them, and the proofs. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-speed-and-size.html).

13.5e. **What Keeps a Fluid Defined.** Whole grains, a top speed and a next step that comes everywhere at once: the theorem, its proof, and what goes wrong without each one. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-whole-grains.html).

## Section 14: Interactions & Forces

When does an interaction become an observation? The proof chain, its four interactions, its Lean source and its verification.

14.1. **Observation Guide.** Observation · 16D proof chain: the observer, the four interactions and the logical chain. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/interactions-and-forces/Observation-Guide.html).

14.2. **Observation Proof Chain.** When does an interaction become an observation? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/interactions-and-forces/Observation-Proof-Chain.html).

14.3. **Photon Interaction.** Can light arrive and leave the atom unchanged? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/interactions-and-forces/Photon-Interaction.html).

14.4. **Electrostatic Interaction.** Can the same receiver be pushed and pulled? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/interactions-and-forces/Electrostatic-Interaction.html).

14.5. **Weak Interaction.** Why does the weak step stop at the partner? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/interactions-and-forces/Weak-Interaction.html).

14.6. **Strong Interaction.** Can a colour-neutral wave respond to a strong interaction? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/interactions-and-forces/Strong-Interaction.html).

14.7. **Observation.lean.** The Lean source of the observation chain. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/interactions-and-forces/Observation-lean.html).

14.8. **Verification.txt.** Lean's run of Observation.lean and the axioms each of its 62 theorems depends on. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/interactions-and-forces/Verification.html).

## Section 15: Thought Experiments

15.0. **Overview.** These are the thought experiments Chris used to create the theories on this site. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/thought-experiments/overview.html).

15.1. **Start Here: All Energy Makes Gravity; Forces Have to be Instantaneous.** [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/thought-experiments/requirements-of-a-theory-of-general-relativity.html). Its check: [closed_box_check.py](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/thought-experiments/closed_box_check.py) and [its output](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/thought-experiments/closed_box_check_output.txt).

## Housekeeping

**Theory names.** The textbook name of each theory beside the name of ours, and where ours is. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/housekeeping/theory-names.html).

**Premises.** What we put in, once each, with its mathematics and where it is worked out. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/housekeeping/premises.html).

**What Follows from Our Premises.** What follows from our premises: every result and formula, with its Lean and a link to its derivation. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/housekeeping/what-follows.html).

**Conjectures.** What we think is true and haven’t proven yet. Each one says what stands already, and what would prove it. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/housekeeping/conjectures.html).

**Numbers and Anchors.** The anchors, the units and every number that follows from them. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/housekeeping/numbers-and-anchors.html).

**Constraints.** The tests every wave has to pass. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/housekeeping/constraints.html).

**Open Values and Gaps.** What still has to be measured or derived. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/housekeeping/open-values-and-gaps.html).

**Physics catalog.** Premises, definitions and results of our physics by stable ID: the places on this site that treat each one, and its Lean declarations. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/housekeeping/physics-catalog.html).

---

[Backup: earlier versions of articles](https://chrisbergstrombeamish.github.io/yang-mass-gap/backup/)
