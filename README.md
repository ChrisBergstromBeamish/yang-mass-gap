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
| [9.2 · The complete wave](docs/three-objects/02-object-geometry.html#spacetime) and [9.10 · The grain](docs/three-objects/10-granularity-the-grain.html#colour-floor) | A complete free wave keeps its energy from one slice to the next. A minimum action for the whole wave alone says little about how much of it occupies the changing modes. |
| [9.16 · What the observer receives](docs/three-objects/16-exists-and-observed.html#visibility) | Compare the share of the emitted energy the receiver needs with the share that arrives. [Test whether one falling curve fits a set of readings](docs/three-objects/16-exists-and-observed.html#ratio-test). |

**What changes with the event?** In the free, electrically neutral scalar model with the stated symmetric metric and unit inertia, the colour part of the wave gives the local bound below. Subtract the colour average to get Φ_col. The norm squares that remainder and integrates only over the internal space.

$$u(X) \geq \frac{3v^2}{2R_C^2}\,\lVert\Phi_{\rm col}(X,\cdot)\rVert^2.$$

**What stays the same?** For a complete packet with action at least ℏ and spectral support above the lowest neutral colour frequency, the whole-wave energy satisfies

$$E(t)=\int_{\mathbb R^3} u(\mathbf x,t)\,d^3x \geq \hbar\sqrt{3}\,v/R_C.$$

[Section 8.16](docs/yang-mills-bridge/length-to-mass.html#spacetime-physics) gives the conditions that force this spectral restriction and a separate proof of the energy bound. The local inequality alone cannot supply a nonzero minimum at every event. The colour-independent sector can carry arbitrarily low frequencies. The construction of interacting four-dimensional Yang–Mills theory remains open.

### How much energy has to reach the observer?

**What we observe is only a subset of what exists.** A permitted wave might never be produced. A wave that forms can escape a particular detector. The mass gap concerns every physical excitation in the specified theory, including those that escape detection. [Section 9.16](docs/three-objects/16-exists-and-observed.html) separates the thresholds.

A photon leaves with 10.2 eV. At a redshift of 3 it brings a quarter of that energy to a pair of hydrogen receivers. The first needs a third to free its electron. The second needs about 15%. Only the second can use this photon to free its electron. The preparation of the receiver changes the share it needs.

- [The two fractions](docs/what-is-a-photon/what-is-a-photon.html#energy-ratios) are the required share η = ε / E and the arriving share s = E_received / E. Here E is the energy sent in the signal. The observer supplies part of the cost, leaving ε for the incoming photon.
- [Find the limiting ratio](docs/three-objects/16-exists-and-observed.html#threshold-scan) by varying the receiver's threshold at a fixed location and time. In an ideal continuous scan of energy eligibility, the last passing setting gives η_edge = s. With real counts we need a calibrated response and repeated measurements.
- [Hold the distance fixed](docs/dark-frequencies/dark-frequencies.html#fixed-distance) and change the motion of the emitter. A single distance law requires us to control these other influences. The four-dimensional colour calculation and the receiver experiment answer different questions.

## Section 1: Our Geometry

1.0. **A particle takes all possible paths: a guide to the geometry.** *Written by Chris:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/all-possible-paths/all-possible-paths.html).

1.1. **Where, when and what.** *Written by Chris:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/where-when-what-geometry/where-when-what-geometry.html).

1.2. **Spin, paths and mass: how much of a particle is here?** *Research article:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/spin-paths-and-mass/spin-paths-and-mass.html). Verification code: [verify_wave_models.py](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/standing-waves-and-schrodinger/verify_wave_models.py).

1.3. **The Schrödinger test: does the wave obey Schrödinger’s equation?** *Research article:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/the-schrodinger-test/the-schrodinger-test.html). Verification code: [verify_wave_models.py](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/standing-waves-and-schrodinger/verify_wave_models.py).

1.4. **Why the wave is squared: from all possible paths to gravity.** *Research article:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/why-the-wave-is-squared/why-the-wave-is-squared.html).

1.5. **Gravity from overlaps: why does gravity grow stronger as two bodies approach, then fall to zero when their centres coincide?** *Research article:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/gravity-from-overlaps/gravity-from-overlaps.html).

1.6. **Granularity: which differences can a detector resolve?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/granularity/granularity.html).

### Backup: the earlier 1.0 and 1.1

Kept in [backup/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/backup).

- **A particle takes all possible paths: a guide to the geometry.** *Summary:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/backup/docs/all-possible-paths/all-possible-paths.html).
- **Where, when and what.** *Working draft:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/backup/docs/where-when-what-geometry/where-when-what-geometry.html).

## Section 2: Internal Spaces

2.0. **Summary.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/the-geometry-inside-a-particle/the-geometry-inside-a-particle.html).

2.1. **The Geometry Inside a Particle.** The summary (2.0) is this article, Internal Spaces · Article 01: [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/the-geometry-inside-a-particle/the-geometry-inside-a-particle.html).

2.2. **The First Internal Space — Charge and Light.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/charge-and-light/charge-and-light.html).

2.3. **The Second Internal Space — Spin and the Weak Interaction.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/spin-and-the-weak-interaction/spin-and-the-weak-interaction.html).

2.4. **The Third Internal Space — Colour and the Strong Interaction.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/colour-and-the-strong-interaction/colour-and-the-strong-interaction.html).

2.5. **The Quark Test: can one wave carry charge, spin and colour?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/the-quark-test/the-quark-test.html).

2.6. **Reconstructing a Quark: can we build the up and down quarks before looking up their charges?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/reconstructing-a-quark/reconstructing-a-quark.html).

The supporting documents of 2.5 and 2.6 (the Markdown versions, the claim registers, the Lean checks, the reproduction script, its output and the checksums): [references/quark-articles-review/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/references/quark-articles-review).

2.7. **Photon: what is a photon?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/what-is-a-photon/what-is-a-photon.html).

## Section 3: The Geometry of i

3.1. **Why Nature Uses Imaginary Numbers.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/01.html).

3.2. **The Geometry of a Quarter Turn.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/02.html).

3.3. **The Complete State of a Standing Wave.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/03.html).

3.4. **The Schrödinger Equation from Real Waves.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/04.html).

3.5. **The Meaning of Negative Energy.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/05.html).

3.6. **Matter and Antimatter — Opposite Internal Rotations.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/06.html).

3.7. **Annihilation and Pair Production.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/07.html).

3.8. **The Antimatter Test.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/geometry-of-i/08.html).

A reader’s guide to Sections 2 and 3: [START-HERE](https://chrisbergstrombeamish.github.io/yang-mass-gap/START-HERE.html). Their verification files: [verification/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/verification); the checksums of this edition: [SHA256SUMS](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/SHA256SUMS).

## Section 4: Standard Model

Particle Reconstruction, seven linked articles.

4.0. **Why three generations? Why can the simplest waves have such different masses?** *A 10–15 minute introduction:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/index.html).

4.1. **Can one geometry explain the quark generations?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Particle-Reconstruction.html).

4.2. **Which particles does the geometry allow?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Particle-Constraints.html).

4.3. **Lepton frequencies and lengths.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Lepton-Frequencies-and-Lengths.html).

4.4. **Six quarks on one internal space.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Six-Quarks.html).

4.5. **The bosons and the Higgs field.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Bosons-and-the-Higgs.html).

4.6. **Reconstructing the Standard Model.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Standard-Model-Reconstruction.html).

The numerical benchmarks (Inputs.json), Run-checks.py and the 20 check scripts of Articles 4.3 to 4.6 (Checks/): [docs/particle-reconstruction/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/particle-reconstruction).

## Section 5: From Quarks to New Particles

5.0. **Where do all the extra particles come from?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/index.html).

5.1. **What can the simplest waves make together?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Combining-Quarks.html).

5.2. **Same quarks, different particles.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Same-Quarks-Different-Particles.html).

5.3. **How do we know a short-lived particle existed?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Reconstructing-a-Resonance.html).

5.4. **Can wave overlap explain a mass difference?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Overlap-and-Mass.html).

5.5. **The three doubly charmed baryons.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Doubly-Charmed-Baryons.html).

5.6. **Four quarks, five quarks, or two hadrons together?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Exotic-Hadrons.html).

5.7. **Could a quark itself vibrate differently?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Internal-Excitations.html).

5.8. **A particle to look for.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/The-Spin-Partner-Test.html).

The calculation checks of Section 5 (Check-the-calculations.py): [docs/from-quarks-to-new-particles/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/from-quarks-to-new-particles).

## Section 6: Dark Matter

**Which numbers can we borrow?** Galaxy images and the microwave sky constrain the theory. Converting them to a cluster mass or a cosmic density uses additional equations. [Section 6.8](docs/bullet-cluster/bullet-cluster.html) keeps the reconstructed mass conditional. [Section 6.9](docs/dark-matter-abundance/dark-matter-abundance.html) uses the Planck fit as an example and explains what needs a new calculation.

6.0. **What crossed the Bullet Cluster?** The introductory guide. A guide to the geometry, from a silent receiver to a collision between two clusters of galaxies. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-overview/dark-matter-overview.html).

6.1. **Curvature with no “what”** What must stay empty, and which receivers would have to remain silent? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter/dark-matter.html).

6.2. **Can a frequency be dark?** Change a spring without changing the note. Watch a detector begin to respond. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-frequencies/dark-frequencies.html).

6.3. **The unit-ring experiment** Three journeys, three counters and a photon that can bounce without being absorbed. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/toy-example/toy-example.html).

6.4. **Can a photon ride on a dark wave?** Two boxes and an opaque screen test whether missing light can come back. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/what-a-photon-is/what-a-photon-is.html).

6.5. **How can a wave with no “what” have mass?** Move every point together. What pulls it back, and what would a small push measure? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-inertia/dark-matter-inertia.html).

6.5a. **Can a wave supply its own restoring force?** Companion to 6.5. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-restoring-force/dark-matter-restoring-force.html).

6.6. **Can curvature sustain itself?** A finite cloud, an empty cavity and the difference between a pull and a source. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-source/dark-matter-source.html).

6.7. **When does a dark wave clump?** Follow a ripple, then ask how much of an isolated cloud must stay together. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-sits-still/dark-matter-sits-still.html).

6.8. **Two circles in the Bullet Cluster** Weigh the gas and trace the bending of light in the same two patches of sky. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/bullet-cluster/bullet-cluster.html).

6.9. **How much dark matter could there be?** Find the initial displacement that a chosen density requires, then put the fitted model to a new test. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-abundance/dark-matter-abundance.html).

6.10. **Does a dark wave change the Yang–Mills gap?** Two coupled notes show why a barely audible excitation can matter to a spectral gap. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-admissible/dark-matter-admissible.html).

The calculations of Section 6 (the Python checks, the Lean files and their results): [references/dark-matter-checks/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/references/dark-matter-checks).

## Section 7: Cosmology and the Big Bang

**Our Big Bang need not be the day the universe began.** Imagine two receivers listening to the same beacons. In our example one can reach 66.67 years into the past and the other 69.93. An earlier history could leave both readings unchanged. What we observe is only a subset of what exists.

We use “our Big Bang” for the proposed beginning of the history we can recover. Why would a physical beginning fall exactly at a limit we can move by changing a receiver? That coincidence could be very unlikely if the receiver’s limit were chosen independently and evenly across a wide range of dates. The model gives no odds for the first flash we actually detect. [See the example and its limits](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/79.html).

7.0. **How far back can we see?** Twelve illustrated articles on light, the causal boundary and the proposed beginning of an observer’s history. Each article has a plain explanation, the physics, the mathematics and an open question. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/index.html).

7.1. **What can the observer catch?** The first atom needs a third of the photon’s starting energy. The second needs about 15%. If a quarter arrives, only the second can free its electron. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/77.html).

7.2. **Does the redshift stretch clocks too?** If recession stretches the wave crests, it also stretches the time between flashes. Throwing away dim signals cannot do that on its own. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/78.html).

7.3. **Whose beginning is it?** The first flash we can recover can be younger than the universe. What would make the two dates coincide? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/79.html).

7.4. **What still acts outside the view?** A photon our detector misses can still warm something nearby. The heat can tell us about the flash long after the light is gone. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/80.html).

7.5. **What happens when we add time to a sphere?** Give one year the same weight as one light-year. A sphere in four dimensions then gives us a smaller ball of space at each earlier date. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/81.html).

7.6. **Can the view grow faster than light?** The first few slices widen faster than light. To measure the growth of our actual view, we have to draw it again at a later date. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/82.html).

7.7. **Why does the earlier sample look hotter?** Keep the light source steady. As lower energies enter the sample, its average can fall even when the source stays at the same temperature. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/83.html).

7.8. **When does the whole universe enter the view?** Try to recover every source on a list made independently. Even if we find them all, another source could be missing from both lists. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/84.html).

7.9. **What does a distant thermometer see?** A molecule responds to the radiation around it. Changing our telescope cannot change the light that already reached the molecule. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/85.html).

7.10. **Where do the light elements come from?** Selecting different light can change which atoms we count. Making the nuclei in the first place requires an actual physical process. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/86.html).

7.11. **Do colours, rulers and clocks agree?** A successful explanation must give the right colours, the right time between flashes and the right apparent shape of the same ruler. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/87.html).

7.12. **Can two histories agree where they overlap?** Two observers can see different amounts of the past and still agree on the signals they share. That agreement gives us a direct test. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/88.html).

Read the open questions in two groups. [Redshift and curvature](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/Redshift-and-Curvature-Gaps.html) covers the paths, clocks and distances. [Other gaps](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/Other-Gaps.html) covers the assumptions and tests that remain beyond that calculation.

[Overview and interactive examples](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/Big-Bang-and-Visibility.html) · [Inherited gaps removed or narrowed](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/Inherited-Gaps.html) · [Observation audit and open questions](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/cosmology/Visibility-and-Open-Questions.html) · [Article plan](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/cosmology/Cosmology-Article-Plan.md) · [Reading guide](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/cosmology/Reading-Guide.md)

The calculation checks of Section 7 (Check-Examples.py): [docs/cosmology/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/cosmology).

## Section 8: The Yang–Mills mass gap

**Standing colour waves and the mass gap.** The first five parts are a 15-minute guide for a high school physics teacher. Part six links to the technical articles. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/index.html).

[The spacetime calculation](docs/yang-mills-bridge/length-to-mass.html#spacetime-plain) follows the wave at each event and derives a sharp lower energy edge in the restricted free model. Articles 8.22 to 8.25 prove information loss for specific observations and give examples of faithful descriptions. The underlying four-dimensional existence and mass gap problem remains open.

- The cover letter: [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/Cover-Letter.html) ([one-page PDF](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/Cover-Letter.pdf)).
- The technical articles: [the technical index](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/index.html#articles).
- The mathematical checks, code and run logs: [the verification page](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/verification.html).
- 8.8, the supplement: [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/supplement/The-Whole-Wave-and-the-Mass-Gap.html). The original 8.1 to 8.7 and their own introduction: [the earlier folder](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/yang-mills-bridge/earlier/index.html).
- The whole edition, with its checksums (SHA256SUMS): [docs/yang-mills-bridge/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/yang-mills-bridge).

### Backup: the earlier Section 8

Kept in [backup/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/backup).

**Mass gap from occupied “what”.** *Working draft:* [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/backup/docs/mass-gap/MassGap.html).
   - A dark sector can coexist with a gap in a separate pure Yang–Mills theory. A dark state inside the target physical state space counts towards its gap. If the sectors interact, a proof for the separate system needs a new argument before it applies to the coupled one ([6.10](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-admissible/dark-matter-admissible.html)).
   - All particles that we can observe need a quantity in the what internal space, with one exception: light. In our picture a photon in flight has no occupied internal matter pattern ([6.0](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/dark-matter-overview/dark-matter-overview.html#light)), and it can still pass the test for entry into a receiver ([6.4](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/what-a-photon-is/what-a-photon-is.html#entry)).
   - As such, there is a minimum value for the Yang–Mills mass gap.

Its seven reference documents (each is also inside it):

- **L01 · Which excitations require occupied “what”?** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/backup/docs/mass-gap/MassGap-L01-Sector.html).
- **L02 · The positive action quantum.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/backup/docs/mass-gap/MassGap-L02-Action.html).
- **L03 · A uniform frequency floor.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/backup/docs/mass-gap/MassGap-L03-Frequency.html).
- **L04 · Complete energy and binding.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/backup/docs/mass-gap/MassGap-L04-Energy.html).
- **L05 · From mode bounds to the physical spectrum.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/backup/docs/mass-gap/MassGap-L05-Spectrum.html).
- **L06 · The Yang–Mills identification.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/backup/docs/mass-gap/MassGap-L06-YangMills.html).
- **L07 · Empty “what”, gravity and sector compatibility.** [read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/backup/docs/mass-gap/MassGap-L07-DarkMatter.html).

Its Lean proofs, in [backup/lean-proofs/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/backup/lean-proofs): MassGapCore.lean, its theorem map (MassGapCore-map.md) and its build report (mass-gap-lean-check.txt).

Its closure work (Plan v4: the four-step document, the analogue theorem on the colour space, its Lean check and the correspondence with the textbook question; Plan v2's files kept, marked superseded): [backup/document-4-closure/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/backup/document-4-closure).

The first upload of 8.8 (the same files as the supplement above): [backup/docs/the-whole-wave-and-the-mass-gap/](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/backup/docs/the-whole-wave-and-the-mass-gap).

## Section 9: Geometry, Granularity and Collapse

**9.0. What changes when a particle becomes something else?** [Read the illustrated introduction and section guide](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/index.html).

This section revisits Part IV, items 28–43, using the particle reconstruction in Sections 4 and 5. In this model Collapse applies to the whole observable universe within the causal boundary over the full time domain. The articles distinguish that premise from the local times of observations and from the conditions still needed for a consistent history.

9.1. **The three objects.** What changes when a neutron decays, and which of the three objects answers each question? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/01-objects-framework.html).

9.2. **Geometry of the complete wave.** Fit a quark and a lepton on the same linked space. What became of the seven earlier spaces? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/02-object-geometry.html).

9.3. **Granularity and the unit of action.** Two arrows can hide a difference. Which action belongs to the whole wave, and which details survive? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/03-object-granularity.html).

9.4. **Collapse across the whole history.** Follow one result through the wave, the apparatus, the energy exchange and the past and future. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/04-object-collapse.html).

9.5. **How the odds change.** When does removing a possibility raise all the remaining probabilities by the same factor? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/05-collapse-odds-paths.html).

9.6. **Decay and the outgoing particles.** Which combinations can leave as complete particles? A possible decay still needs a rate. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/06-collapse-decay.html).

9.7. **Fusion during an encounter.** Follow two waves into a shared arrangement and account for the energy that has to leave. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/07-collapse-fusion.html).

9.8. **How a wave carries velocity.** Find the motion in the phase of a wave that has an entire past and future. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/08-collapse-velocity.html).

9.9. **The minimum collapse step.** How far must a packet move in space and time before a proposed successor passes the overlap test? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/09-collapse-minimum-step.html).

9.10. **What the grain resolves.** When does a minimum action give a minimum energy for a complete colour wave? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/10-granularity-the-grain.html).

9.11. **Baryon number and the colour singlet.** Test the whole-number rule on quarks, antiquarks and the several ways to make a colour singlet. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/11-geometry-baryon-constraints.html).

9.12. **Units of distance and velocity.** Which scales follow from the equations and which have to be measured? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/12-units-distance-velocity.html).

9.13. **Granularity for a moving observer.** Compare the same step on two clocks, then let each observer look for a step of their own. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/13-relativity-granularity.html).

9.14. **One collapse, several clocks.** How can a common event have different local clock readings? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/14-relativity-collapse.html).

9.15. **A grain in space and time.** Look for the shortest admissible step when a wave can move as well as change phase. [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/15-relativity-grain.html).

9.16. **What exists and what we can observe.** An atom emits light now. A telescope receives it later. Which events pass the energy test, and which ones can send us light? [Read it](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/16-exists-and-observed.html).

[Original articles and revisions](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/sources.html) · [Model choices and open tests](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/three-objects/reviews.html) · [Reproducible calculations](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/three-objects/checks)
