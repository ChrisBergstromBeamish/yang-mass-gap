# The Quark Test

**Can one wave carry charge, spin and colour?**

Internal Spaces · Article 2.5 · 12 December 2026

The equations have the same numbers as in The-Quark-Test.html. Open that file in a browser to vary the figures.

<a id="target"></a>

## Section 01 · The equations a quark must satisfy

**Three tests on the same quark share**

| Property | Symmetry | Generator | Equation to recover |
| --- | --- | --- | --- |
| Spin | SU(2) of spatial rotations | ${S}_{i}=\hbar {\sigma }_{i}/2$ | ${S}_{z}=\pm \hbar /2$ on projection eigenstates |
| Colour | $\mathrm{SU}(3{)}_{c}$ | ${T}_{c}^{a}={\lambda }_{a}/2$ | $[{T}^{a},{T}^{b}]=i{f}^{abc}{T}^{c}$ |
| Electric charge | $\mathrm{U}(1{)}_{\mathrm{EM}}$ | $Q$ in units of e | $Q={T}_{W}^{3}+{Y}_{W}/2$ |

A quark and an antiquark form a colour singlet. Turn the colour frame and the pair stays unchanged. Now let a magnetic field act on the quark’s spin. Must the pair still be a singlet after that operation? The answer depends on which field we apply. We will calculate the difference.

The earlier *Schrödinger test* asked whether translating a standing pattern gives the wave equation observed in the laboratory. Here we ask a harder question. Can a single wave carry three properties, respond correctly to three different kinds of transformation and still move according to one equation?

> **The answer is conditional.** The chosen wave families recover the spin and colour algebras. The electroweak construction sets the electric generator. A first-order relativistic motion law then gives a Dirac equation, and a particular rule for comparing neighbouring waves gives its interaction terms. At each step we will identify an alternative that the previous step alone cannot exclude.

> **What counts as one wave?** Take a whole history allowed by the theory, for example a meson between its formation and decay. Identify one quark share in that history. The charge reading, rotation response and colour action must all apply to that same share. This paper constructs the actions on common amplitudes. A physical account must also show that the whole can form and evolve with those amplitudes. [10]

### Conventions that keep the test honest

Write $Q$ for electric charge in units of the positive elementary charge $e$. The dimensional charge is $q=eQ$. The earlier papers sometimes called the dimensional charge $Q$ and therefore wrote $Q/e$ where this article writes $Q$. Use ${S}_{i}$ for physical spin, ${T}_{W}^{i}$ for weak isospin, ${I}_{3}$ for strong flavour isospin and ${T}_{c}^{a}$ for colour. Similar matrices can act on different parts of the same state.

The group of spin rotations is the double cover of spatial rotations. It says how the particle transforms when we rotate our axes. Weak isospin acts on partners such as up and down. Colour transforms the three components of a colour state. A local change of colour basis leaves the physics unchanged. We use the same word “rotation” for several actions because the mathematics is related. Only one of them turns the laboratory.

### The equation at the end of the test

Take one massive quark flavour after electroweak symmetry breaking, in specified electromagnetic and colour backgrounds. Temporarily switch off the W and Z interactions. Use natural units $\hbar =c=1$ in relativistic field equations. Our target is the matter equation [1] [2]

**(1)**

$$
(i{\gamma }^{\mu }{D}_{\mu }-m)\psi =0
$$

$$
{D}_{\mu }={\partial }_{\mu }+ieQ{A}_{\mu }+i{g}_{s}{G}_{\mu }^{a}{T}_{c}^{a}
$$

The four spinor components and three colour entries form a twelve-component field. The electric charge of this flavour is a number multiplying the identity. The gamma matrices act on the spinor index. The colour matrices act on the colour index. In quantum field theory $\psi$ is a field, and a quark is not an isolated particle that can be sent through a laboratory interferometer. The wave calculations below test the transformation laws and the one-particle limit in prescribed fields.

<a id="spin"></a>

## Section 02 · How a rotation becomes a spin measurement

**Internal input** Select the fundamental two-component mode of the spin space and identify its left action with physical rotations.

Let the spin coordinate be $s\in \mathrm{SU}(2)$, the unit three-sphere. In the preceding spin paper the scalar harmonic $\sqrt{2}\,\mathrm{tr}({s}^{\dagger }C)$ carried two independent indices. Under left translation $s\mapsto {S}^{-1}s$ its coefficient transforms as $C\mapsto SC$. Keep the second index fixed for a moment. What remains is a two-component spin amplitude $\chi$. The separate right translation, when used for weak isospin, commutes with this one.

A traceless Hermitian two-by-two generator has a real diagonal difference and a complex off-diagonal entry. Choosing orthogonal axes and the conventional orientation gives the Pauli basis [3]

**(2)**

$$
{\sigma }_{x}=(\begin{matrix}0 & 1 \\ 1 & 0\end{matrix}),\quad {\sigma }_{y}=(\begin{matrix}0 & -i \\ i & 0\end{matrix}),\quad {\sigma }_{z}=(\begin{matrix}1 & 0 \\ 0 & -1\end{matrix})
$$

Their products satisfy the following identity. Multiplying the first two matrices gives $i{\sigma }_{z}$, reversing them gives $-i{\sigma }_{z}$, and each squares to the identity. The remaining cases follow cyclically.

**(3)**

$$
{\sigma }_{i}{\sigma }_{j}={\delta }_{ij}I+i{\epsilon }_{ijk}{\sigma }_{k}
$$

Why half an angle? Represent a unit spatial direction $n$ by the matrix $n\cdot \sigma$. Conjugating this matrix by ${U}_{z}(\beta )=\mathrm{diag}({e}^{-i\beta /2},{e}^{i\beta /2})$ rotates its two off-diagonal entries by opposite phases of magnitude $\beta$. For instance ${U}_{z}{\sigma }_{x}{U}_{z}^{\dagger }={\sigma }_{x}\mathrm{cos}\beta +{\sigma }_{y}\mathrm{sin}\beta$. Thus the spatial vector turns by $\beta$ when the two spinor components acquire half angles.

**(4)**

$$
{U}_{i}(\beta )={e}^{-i\beta {\sigma }_{i}/2}={e}^{-i\beta {S}_{i}/\hbar },\quad {S}_{i}=\frac{\hbar }{2}{\sigma }_{i}
$$

One full spatial turn gives $-I$. A second gives $I$. The first sign can affect interference relative to a path on which the spin was not turned. A common sign on every path cancels from all probabilities.

### Three consequences from one product

Subtract the reversed Pauli product to get the commutator. Square and sum to obtain the invariant spin magnitude. Finally read the diagonal entries of ${S}_{z}$.

**(5)**

$$
[{S}_{i},{S}_{j}]=i\hbar {\epsilon }_{ijk}{S}_{k},\quad {\mathbf{S}}^{2}={\sum }_{i}{S}_{i}^{2}=\frac{3}{4}{\hbar }^{2}I
$$

$$
\sqrt{s(s+1)}\hbar =\frac{\sqrt{3}}{2}\hbar ,\quad s=1/2,\quad {m}_{s}=\pm 1/2
$$

Here $s$ in the last line denotes the dimensionless spin quantum number. The spin magnitude $\sqrt{3}\hbar /2$ differs from the maximum projection $\hbar /2$. A spin measurement along a chosen axis gives one of the two projections, even if its average over many trials lies strictly between them.

For an initial spin-up state rotate about $y$. Its components become $(\mathrm{cos}(\beta /2),\mathrm{sin}(\beta /2){)}^{T}$. With the usual squared-amplitude rule the resulting probabilities are

**(6)**

$$
{P}_{+}={\mathrm{cos}}^{2}(\beta /2),\quad {P}_{-}={\mathrm{sin}}^{2}(\beta /2),\quad \langle {S}_{z}\rangle =\frac{\hbar }{2}\mathrm{cos}\beta
$$

**Experiment 01 · A full turn restores spin direction before it restores phase**

Rotate a spin-up state about y in one arm of a balanced two-path interferometer. Compare a spin-up measurement on the rotated arm with the bright output port A after both paths meet.

At 360° the spin-up probability is 100% and the probability at port A is zero. The relative minus sign moves all counts to port B.

Spin up has probability cos²(β/2). For a coherent reference arm and no extra phase, port A has probability (1 + cos(β/2))/2. The apparatus is an idealised spin experiment.

The sphere also supports integer and higher half-integer representations. The selected fundamental harmonic explains the half-angle pattern once chosen. A rule selecting this harmonic for quarks, fermionic statistics and the measurement rule are separate inputs.

<a id="colour"></a>

## Section 03 · How three basis states give eight generators

**Internal input** Choose the triplet profile and preserve both the Hermitian product and the oriented volume of three columns.

Let $g\in \mathrm{SU}(3)$ be the colour coordinate. The wave corresponding to the coefficient $z\in {\mathbb{C}}^{3}$ is ${Y}_{z}(g)=gz$. Its internal norm uses invariant volume with total measure one. The three unit columns give three orthogonal waves.

**(7)**

$$
|r\rangle =(1,0,0{)}^{T},\quad |g\rangle =(0,1,0{)}^{T},\quad |b\rangle =(0,0,1{)}^{T}
$$

$$
\int (gw{)}^{\dagger }(gz)\,d\mu (g)={w}^{\dagger }z
$$

The ket $|g\rangle$ denotes green. The argument $g$ of the wave denotes a group element. The names describe a chosen basis. A common change of colour basis cannot affect a prediction.

An infinitesimal transformation $U=I+i{\alpha }_{a}{T}_{c}^{a}+O({\alpha }^{2})$ preserves the inner product if its generators are Hermitian. Preserving the determinant requires them to be traceless. Three pairs of off-diagonal entries give six real directions and the traceless diagonal gives two more.

### The full Gell-Mann basis in three lines

Let ${E}_{ij}$ have its only nonzero entry, one, at row $i$ and column $j$. Each ordered pair below specifies two successive matrices. This lists all eight explicitly. [4]

**(8)**

$$
({\lambda }_{1},{\lambda }_{2})=({E}_{12}+{E}_{21},-i{E}_{12}+i{E}_{21}),\quad {\lambda }_{3}={E}_{11}-{E}_{22}
$$

$$
({\lambda }_{4},{\lambda }_{5})=({E}_{13}+{E}_{31},-i{E}_{13}+i{E}_{31})
$$

$$
({\lambda }_{6},{\lambda }_{7})=({E}_{23}+{E}_{32},-i{E}_{23}+i{E}_{32}),\quad {\lambda }_{8}=\frac{{E}_{11}+{E}_{22}-2{E}_{33}}{\sqrt{3}}
$$

Use ${T}_{c}^{a}={\lambda }_{a}/2$. These matrices are orthogonal under the trace. A commutator is traceless and anti-Hermitian, so expansion in this basis gives

**(9)**

$$
\mathrm{tr}({T}_{c}^{a}{T}_{c}^{b})=\frac{{\delta }^{ab}}{2},\quad [{T}_{c}^{a},{T}_{c}^{b}]=i{f}^{abc}{T}_{c}^{c}
$$

$$
{f}^{abc}=-2i\,\mathrm{tr}([{T}_{c}^{a},{T}_{c}^{b}]{T}_{c}^{c})
$$

The tensor is real and totally antisymmetric by Hermiticity and cyclicity of the trace. For example the first three matrices restrict to a Pauli block on red and green, and $[{T}_{c}^{1},{T}_{c}^{2}]=i{T}_{c}^{3}$. The other five directions let the third basis state participate or supply the remaining diagonal phase.

### A test that a single quark must fail

Expanding an arbitrary matrix in the eight directions together with the normalised identity gives the completeness identity. Suppress the colour subscript in this calculation.

**(10)**

$$
{\sum }_{a}{T}_{ij}^{a}{T}_{kl}^{a}=\frac{1}{2}({\delta }_{il}{\delta }_{jk}-\frac{1}{3}{\delta }_{ij}{\delta }_{kl})
$$

Set $k=j$ and sum over $j$. The first term supplies three copies of the identity and the second subtracts a third, before the overall factor of one half.

**(11)**

$$
{\sum }_{a=1}^{8}{T}^{a}{T}^{a}=\frac{4}{3}{I}_{3}
$$

This single-quark value could never be zero. To test a hadron, first combine the generators on *all* its colour factors in a common frame, using $-{T}^{a*}$ on an antiquark and including gluon factors when present. In a finite colour tensor space the exact equivalence is

**(12)**

$$
{C}_{\mathrm{tot}}^{2}={\sum }_{a}({T}_{\mathrm{tot}}^{a}{)}^{2},\quad \langle H|{C}_{\mathrm{tot}}^{2}|H\rangle ={\sum }_{a}\Vert {T}_{\mathrm{tot}}^{a}|H\rangle {\Vert }^{2}
$$

$$
{C}_{\mathrm{tot}}^{2}|H\rangle =0\quad \Leftrightarrow \quad {T}_{\mathrm{tot}}^{a}|H\rangle =0\quad \mathrm{for}\quad \mathrm{all}\quad a
$$

Every summand is nonnegative. For a quark–antiquark pair represented by a matrix $M$, the total generator acts by ${T}^{a}M-M{T}^{a}$. The normalised identity ${I}_{3}/\sqrt{3}$ passes all eight tests at once. Article 2.6 will build the corresponding three-quark state.

> **Singlet versus confinement.** A singlet is invariant under a common colour rotation. Describing separated fields requires gauge transport, and local gauge invariance imposes Gauss’s law. Explaining why isolated coloured states do not appear in the physical spectrum is a further dynamical problem. [2] [5]

<a id="charge"></a>

## Section 04 · What the electric circle fixes

**Internal input** Periodicity gives integers. The electric unit and the weak and hypercharge assignments require additional information.

Let $\phi$ be an internal angle. A mode that changes by a definite phase under every shift has the form ${Y}_{n}(\phi )={e}^{in\phi }$. Single-valuedness after a full circuit requires $n\in \mathbb{Z}$. Differentiation is a way of reading off its winding.

**(13)**

$$
-i{\partial }_{\phi }{Y}_{n}=n{Y}_{n},\quad Q{Y}_{n}=\frac{n}{3}{Y}_{n}
$$

In the second expression we use the series convention that three winding units equal one positive elementary charge. That normalisation is a choice. It is useful to ask why quarks occupy the particular windings $2$ and $-1$. Article 2.6 compares two ways to select the pair, with different assumptions in each.

A real standing displacement alone can combine opposite windings. Their densities are identical. To represent a signed charge keep a complex orientation, for example by retaining both displacement and rate and selecting a frequency branch. Reversing the winding then changes the transformation law while preserving the density.

<a id="standing"></a>

### Does a full turn give a standing wave?

Compare a single positive winding with an equal superposition of opposite windings. Both return after one circuit. With the same positive-frequency time factor, the first has a travelling phase. The second has fixed nodes, like a standing wave on a ring.

$$
e^{in\phi},\qquad \frac{e^{in\phi}+e^{-in\phi}}{\sqrt{2}}=\sqrt{2}\cos(n\phi)
$$

For a positive integer n, equation (13) gives the first profile definite charge n/3. The second has half its norm at each sign. Its mean charge is zero and its charge variance is n²/9. This is a comparison of functions on the circle. A physical superposition of different total charges would require separate justification. A signed standing pattern in the proposed geometry needs a specified carrier for the sign, such as an oriented pair of field components. [10]

### Two different meanings of isospin

Before electroweak breaking use weak hypercharge ${Y}_{W}$ with the convention in which a Higgs doublet has ${Y}_{W}=1$. The lower Higgs component has ${T}_{W}^{3}=-1/2$. A continuous generator $a{T}_{W}^{3}+b{Y}_{W}$ that leaves its nonzero vacuum value fixed must satisfy $-a/2+b=0$. Choose the normalisation so that the charged weak step is one. [1]

**(14)**

$$
Q={T}_{W}^{3}+\frac{{Y}_{W}}{2}
$$

For the left quark doublet ${Y}_{W}=1/3$ gives ${Q}_{u}=1/2+1/6=2/3$ and ${Q}_{d}=-1/2+1/6=-1/3$. Both right-handed quarks have ${T}_{W}^{3}=0$. Their hypercharges must be $4/3$ and $-2/3$ to give the same electric charges.

The Gell-Mann–Nishijima relation for the three light flavours uses strong flavour isospin ${I}_{3}$, baryon number $B$ and strangeness $\mathcal{S}$. Here $B=1/3$ for each quark, ${I}_{3}=(1/2,-1/2,0)$ and $\mathcal{S}=(0,0,-1)$ in the order up, down, strange. [5] [6]

**(15)**

$$
Q={I}_{3}+\frac{B+\mathcal{S}}{2}
$$

**Same electric answer, different isospin labels**

| Quark | Weak ${T}_{W}^{3}$ on the left | Strong ${I}_{3}$ | $B$ | $\mathcal{S}$ | $Q$ |
| --- | --- | --- | --- | --- | --- |
| Up | +1/2 | +1/2 | 1/3 | 0 | +2/3 |
| Down | −1/2 | −1/2 | 1/3 | 0 | −1/3 |
| Strange | −1/2 | 0 | 1/3 | −1 | −1/3 |

For a strange quark the strong isospin projection is zero, while its left-handed weak projection is minus one half. Both formulae give the same electric charge. The second formula is a useful identity among the light-flavour assignments. Applying it to charm without extending the flavour labels would give a wrong answer.

### From winding to the electromagnetic derivative

Compare the angle origins at neighbouring spacetime points by a one-form ${a}_{\mu }$. Acting on a separated mode gives

**(16)**

$$
({\partial }_{\mu }+{a}_{\mu }{\partial }_{\phi })({\psi }_{n}{e}^{in\phi })={e}^{in\phi }({\partial }_{\mu }+in{a}_{\mu }){\psi }_{n}
$$

$$
{a}_{\mu }=\frac{e}{3}{A}_{\mu }\quad \Rightarrow \quad {D}_{\mu }{\psi }_{n}=({\partial }_{\mu }+ieQ{A}_{\mu }){\psi }_{n}
$$

The common comparison rule produces the factor $n$ in every coupling. Under $\psi '={e}^{-ieQ\alpha }\psi$ and $A{'}_{\mu }={A}_{\mu }+{\partial }_{\mu }\alpha$, differentiating the phase cancels the shift of the potential. Thus $D{'}_{\mu }\psi '={e}^{-ieQ\alpha }{D}_{\mu }\psi$.

Gauge covariance and charge conservation are different statements. For one Dirac flavour with vector couplings the equation and its adjoint give a conserved current. The colour terms cancel upon contracting the colour indices, and the two mass terms cancel between the equations.

**(17)**

$$
{j}^{\mu }=eQ\,\bar{\psi }{\gamma }^{\mu }\psi ,\quad {\partial }_{\mu }{j}^{\mu }=0
$$

With charged weak transitions active, an individual flavour current can change. Total electric charge includes the other participating fields. A comparison of how the charge acts at one point with how it acts after a weak step will be central to the reconstruction.

<a id="dirac"></a>

## Section 05 · Can those three equations describe one moving wave?

**Conditional derivation** We require unitary first-order time evolution, a Hamiltonian local and first order in space, isotropy and the relativistic free spectrum.

Spin, charge and colour have so far told us how to transform a state. They have left its speed and energy undecided. Here is a short way to see what must be added for a massive spin-half particle.

Take a free wave with two spin components and no preferred spatial direction. A Hermitian two-by-two matrix is a scalar plus a real vector times the Pauli matrices. Isotropy and first order in momentum therefore give $H=aI+b\sigma \cdot \mathbf{p}$, with constants $a,b$. Its two eigenvalues are $a\pm b|\mathbf{p}|$. They cannot supply the two branches of $\pm \sqrt{|\mathbf{p}{|}^{2}+{m}^{2}}$ for a nonzero mass at all momenta.

### The minimum enlargement for a complex-linear first-order Hamiltonian

Let identical spin doublets have a multiplicity index. Use units $c=\hbar =1$. The matrix multiplying the spin vector can now act on that index, as can the rest term. Suppress colour and fix a positive mass.

**(18)**

$$
H(\mathbf{p})=(\sigma \cdot \mathbf{p})\otimes A+m{I}_{2}\otimes B
$$

Here $A,B$ are Hermitian matrices on the multiplicity index. Impose the relativistic dispersion on every component, with energy zero fixed at the centre of the positive and negative branches. Squaring and comparing powers of momentum yields

**(19)**

$$
{H}^{2}=(|\mathbf{p}{|}^{2}+{m}^{2})I\quad \Rightarrow \quad {A}^{2}={B}^{2}=I,\quad AB+BA=0
$$

Two nonzero scalar numbers cannot satisfy the last condition along with the first two. Two-by-two matrices can. Choose $A={\sigma }_{x}$ and $B={\sigma }_{z}$ on the copy index. The matrices ${\alpha }_{i}={\sigma }_{i}\otimes A$ and $\beta ={I}_{2}\otimes B$ then have the required anticommutators. Set ${\gamma }^{0}=\beta$ and ${\gamma }^{i}=\beta {\alpha }_{i}$ with metric signs $(+,-,-,-)$. Multiplying the Hamiltonian equation by $\beta$ gives

**(20)**

$$
i{\partial }_{t}\psi =(-i{\alpha }_{i}{\partial }_{i}+\beta m)\psi \quad \Leftrightarrow \quad (i{\gamma }^{\mu }{\partial }_{\mu }-m)\psi =0
$$

This is the free Dirac equation. It is a reconstruction within the stated class. A massless Weyl field can use two components. A square-root Hamiltonian could recover the positive massive branch by giving up spatial first-order locality. The internal sphere alone excludes neither option. [3]

### Add the comparison laws

For a colour triplet a spacetime-dependent change of basis $U(x)$ contributes an extra derivative $({\partial }_{\mu }U)\psi$. A traceless anti-Hermitian connection ${\mathcal{B}}_{\mu }=i{g}_{s}{G}_{\mu }^{a}{T}_{c}^{a}$ cancels it when it transforms as

**(21)**

$$
\mathcal{B}{'}_{\mu }=U{\mathcal{B}}_{\mu }{U}^{\dagger }+U{\partial }_{\mu }{U}^{\dagger }
$$

Electric phase and colour transformations commute. Covariance for both puts their two terms in the same derivative. If we assume minimal coupling, replacing the derivative of the free equation by this one gives the target in Section 1. Global symmetry alone does not require an independent propagating comparison field. Choosing dynamics for those fields is a separate step.

### What equations govern the fields themselves?

For the standard leading kinetic terms in flat spacetime, write $[{D}_{\mu },{D}_{\nu }]=ieQ{F}_{\mu \nu }+i{g}_{s}{\mathcal{G}}_{\mu \nu }$. Use ${G}_{\mu }={G}_{\mu }^{a}{T}_{c}^{a}$. Then

**(22)**

$$
{F}_{\mu \nu }={\partial }_{\mu }{A}_{\nu }-{\partial }_{\nu }{A}_{\mu }
$$

$$
{\mathcal{G}}_{\mu \nu }={\partial }_{\mu }{G}_{\nu }-{\partial }_{\nu }{G}_{\mu }+i{g}_{s}[{G}_{\mu },{G}_{\nu }]
$$

Varying $-{F}_{\mu \nu }{F}^{\mu \nu }/4-\mathrm{tr}({\mathcal{G}}_{\mu \nu }{\mathcal{G}}^{\mu \nu })/2$ together with the minimally coupled matter action gives the Maxwell and Yang–Mills equations. For the one flavour shown they are

**(23)**

$$
{\partial }_{\mu }{F}^{\mu \nu }=eQ\,\bar{\psi }{\gamma }^{\nu }\psi
$$

$$
({\partial }_{\mu }{\mathcal{G}}^{\mu \nu }+i{g}_{s}[{G}_{\mu },{\mathcal{G}}^{\mu \nu }]{)}^{a}={g}_{s}\,\bar{\psi }{\gamma }^{\nu }{T}_{c}^{a}\psi
$$

The superscript $a$ denotes the coefficient in the generator basis. The colour commutator is absent from the abelian equation. The previous colour paper derived a route to the kinetic term from a cost assigned to the squared difference of two transports. That cost and the quantum field measure remain physical inputs. [2]

<a id="pauli"></a>

## Section 06 · A stronger test than free motion

**Worked example** Keep the electromagnetic field only and restore ℏ. Take c = 1. This is a leading nonrelativistic calculation.

A free wave packet can spread correctly while having the wrong response to a magnetic field. The magnetic moment is therefore a sensitive test of whether charge and spin really operate in a common equation.

Write $\pi =-i\hbar \nabla -q\mathbf{A}$, $q=eQ$, $\mathbf{B}=\nabla \times \mathbf{A}$ and use scalar potential $\Phi$. This agrees with the earlier covariant convention ${A}_{\mu }=(\Phi ,-\mathbf{A})$. In the Dirac basis remove the rest phase ${e}^{-imt/\hbar }$ and call the upper and lower two-component fields $\phi$ and $\chi$.

**(24)**

$$
i\hbar {\partial }_{t}\phi =q\Phi \phi +(\sigma \cdot \pi )\chi
$$

$$
i\hbar {\partial }_{t}\chi =(q\Phi -2m)\chi +(\sigma \cdot \pi )\phi
$$

For positive-energy modes with weak, slowly varying backgrounds and small kinetic energy compared with the rest energy, take $\chi \approx (\sigma \cdot \pi )\phi /(2m)$. The components of $\pi$ do not commute. This is exactly the place where the magnetic response enters. [3]

**(25)**

$$
[{\pi }_{i},{\pi }_{j}]=iq\hbar {\epsilon }_{ijk}{\mathbf{B}}_{k}
$$

$$
(\sigma \cdot \pi {)}^{2}={\pi }^{2}+\frac{i}{2}{\epsilon }_{ijk}{\sigma }_{k}[{\pi }_{i},{\pi }_{j}]={\pi }^{2}-q\hbar \sigma \cdot \mathbf{B}
$$

Substitute back into the upper equation. The result is the Pauli equation.

**(26)**

$$
i\hbar {\partial }_{t}\phi =[\frac{{\pi }^{2}}{2m}+q\Phi -\frac{q\hbar }{2m}\sigma \cdot \mathbf{B}]\phi
$$

With zero vector potential and no spin-dependent field this is Schrödinger’s equation for each component. With a uniform magnetic field, compare the last term with $-gq\mathbf{S}\cdot \mathbf{B}/(2m)$. The minimally coupled Dirac theory gives $g=2$ at tree level. At fixed orbital state the magnitude of the leading spin separation is $|q|\hbar |\mathbf{B}|/m$.

### Put all three properties in the same term

Restore the colour background. In this paragraph take $\hbar =c=1$ and let ${\Pi }_{i}$ denote the full spatial kinetic momentum including electric and colour potentials, acting on the internal colour index. Define the combined magnetic response by the commutator, which fixes its sign convention.

**(27)**

$$
[{\Pi }_{i},{\Pi }_{j}]=i{\epsilon }_{ijk}{\mathcal{B}}_{k},\quad {\mathcal{B}}_{k}=eQ{B}_{k}{I}_{3}+{g}_{s}{B}_{k}^{a}{T}_{c}^{a}
$$

The ${B}_{k}$ are electromagnetic magnetic-field components. The ${B}_{k}^{a}$ are the chromomagnetic components in the same convention, including the noncommuting colour potential term. The spin matrices commute with the colour matrices. The identical Pauli product calculation therefore gives the leading magnetic term for a heavy quark in a prescribed, slowly varying background.

**(28)**

$$
{H}_{\mathrm{mag}}=-\frac{1}{2m}{\sum }_{k}{\sigma }_{k}\otimes (eQ{B}_{k}{I}_{3}+{g}_{s}{B}_{k}^{a}{T}_{c}^{a})
$$

Here is a direct answer to the original question. The spin profile fixes the Pauli matrices. Electric winding fixes the factor multiplying the ordinary magnetic field. The triplet fixes the generators multiplying the colour field. They act together on a single two-by-three array of amplitudes. The coefficient shown follows from minimal Dirac dynamics at tree level. Matching a quantum effective theory can change it. The low-momentum heavy-quark expansion is not a controlled model of a light up or down quark inside a proton.

<a id="singlet-response"></a>

### Will the colour singlet survive a spin flip?

Take the normalised quark–antiquark colour matrix M = I₃/√3 from Section 03. The quark starts with spin up along z. Leave the antiquark alone and take just the x term of (28) on a heavy quark. Write b = eQBₓ and c = gₛBₓ³ for the two field coefficients, with the colour field along T³ = diag(1, −1, 0)/2. The letter c here denotes the field coefficient. We keep the speed of light at unity.

The spin matrix σₓ turns up into down. Strip off the common factor −1/(2m). Acting from the left on M leaves the following colour matrix in the down component.

$$
X=(bI_3+cT^3)M=bM+\frac{cT^3}{\sqrt3}
$$

Project back with the trace product. The singlet amplitude is tr(M†X) = b because T³ is traceless. The orthogonal term survives in the squared norm. Using (9) gives tr(X†X) = b² + c²/6. Any real unit direction in the eight generators gives the same factor 1/6.

**Squared norms for one insertion · eBₓ and gₛBₓ³ each set to one common field unit**

| Charge Q | Singlet part | Orthogonal part | Full result |
| --- | --- | --- | --- |
| +2/3 | 4/9 | 1/6 | 11/18 |
| −1/3 | 1/9 | 1/6 | 5/18 |

An ordinary magnetic insertion leaves the colour singlet intact. A purely chromomagnetic insertion on this one factor has zero singlet projection and nonzero norm. Projecting first would lose all of that response. The numbers compare squared matrix elements with the common mass factor removed. They give neither transition probabilities nor a meson energy splitting.

> **Where did the colour go?** The traceless part transforms as an octet under a common rotation. The calculation kept a prescribed external colour field in a common frame. For a closed physical system the field and all other colour factors must enter the singlet test. A coloured pair alone cannot be the proposed outgoing hadron.

### An alternative with the same free motion

One could instead start with two copies of the spin-independent Schrödinger equation and add $-gq\mathbf{S}\cdot \mathbf{B}/(2m)$ with any real coefficient. All these laws agree for the free wave. Rotation symmetry and electromagnetic gauge covariance permit the extra term. Even a relativistic effective theory can contain an additional Pauli coupling. The coefficient two came from first-order Dirac motion with minimal coupling.

For a clean laboratory comparison use the electron, which carries the same spin representation and has no colour. Fan and colleagues measured the positive magnitude ratio $g/2=1.00115965218059(13)$. [7] The tree value is one. The small, precisely resolved excess is where quantum corrections matter. The simple internal construction has not calculated those corrections. For quarks one must also address strong interactions and confinement. A measured proton magnetic moment cannot be substituted for a free quark moment.

<a id="review"></a>

## Section 07 · What passed, and what is still a choice?

**Review of the proof chain**

| Claim | Status | What the argument requires |
| --- | --- | --- |
| Spin projections and algebra | Derived | Fundamental spin mode and the rotation convention. Measurement uses squared amplitudes. |
| Colour algebra | Derived | Triplet with exact inner product and oriented volume. |
| Singlet condition | Proved for colour tensors | Total generators act on all factors. Confinement is a further claim. |
| Electric charge | Conditional | Higgs vacuum fixes the generator. Hypercharge assignments need an independent constraint. |
| Standing pattern | Circle example | Equal opposite windings have zero mean and variance n²/9 in charge units. A physical sign rule is a separate input. |
| Free Dirac equation | Derived in class | Complex-linear first-order local law, spin doublets, isotropy and relativistic spectrum. |
| Interacting matter equation | Matched | Supply connection fields and minimal coupling. Field dynamics need their own action. |
| Magnetic moment | Leading result | Minimal Dirac motion gives g = 2. The measured electron excess requires quantum corrections. |
| Spin flip on a singlet | One insertion | A single colour generator leaves squared norm c²/6 outside the singlet. The field and spectator matter belong in the full dynamics. |

Three questions now have different answers. Can the actions share one set of coefficients? Yes. Do the specified internal circuits admit that profile? We must check the field and its returns together. Does the dynamics preserve the chosen space? A single magnetic insertion already shows why that last check matters.

Article 2.6 withholds the electric charges. It compares quantum consistency with a proposed rule for choosing the lowest joint harmonics. A profile can pass every return and still fall outside that choice. Whether it can propagate is another question. [11] [15]

<a id="reproduction"></a>

## Appendix A · Formal checks and reproducibility

The companion HTML contains the source code and the claim register. The same files are supplied individually beside this Markdown edition. The numerical checks use only the Python standard library. The claim register contains the assumptions, scope, sources and checksums for independent review.

### What the two documents check together

Lean checks seventeen algebraic statements, including the scaled diagonal spin-flip identity, the two anomaly residuals, the congruences for joint returns and the minimum over all integer triplet offsets. The trace formulae, field content, paths and dynamical laws enter as assumptions. These proofs concern the finite calculations.

~~~
lean +leanprover/lean4:v4.37.0-rc1 -j1 QuarkChecks.lean
python -X utf8 reproduce.py
~~~

Python checks the matrices, both singlets, 40 magnetic insertions, 61 charge offsets and 400 transmission cases. It recovers twelve complex coefficients at fixed winding in one colour frame. The eight signed quaternion axes integrate the quadratic spin moments by symmetry. A separate sample checks the two return phases for twelve scalar basis profiles of one copy and compares the unrestricted shift with the restricted weak ladder.

<a id="reading"></a>

## Appendix B · Sources and project context

[1] Particle Data Group. [Electroweak Model and Constraints on New Physics](https://pdg.lbl.gov/2024/reviews/rpp2024-rev-standard-model.pdf). Review of Particle Physics (2024), §10. Weak doublets, hypercharge, neutral mixing and the Higgs vacuum.

[2] Particle Data Group. [Quantum Chromodynamics](https://pdg.lbl.gov/2024/reviews/rpp2024-rev-qcd.pdf). Review of Particle Physics (2024), §9. Quark and gluon fields, covariant derivatives and colour.

[3] V. P. Nair. [Lectures on Quantum Mechanics](https://nair.ccny.cuny.edu/Notes-QM.pdf). Chapter 22. The Dirac equation and its nonrelativistic limit.

[4] H. E. Haber. [Useful relations among the generators in the defining and adjoint representations of SU(N)](https://arxiv.org/abs/1912.13302). Completeness, structure constants and Casimir normalisations.

[5] Particle Data Group. [Quark Model](https://pdg.lbl.gov/2024/reviews/rpp2024-rev-quark-model.pdf). Review of Particle Physics (2024). Quark assignments, colour and spin–flavour symmetry.

[6] S. G. Naculich. [Flavour quantum numbers and the Gell-Mann–Nishijima relation](https://tildesites.bowdoin.edu/~naculich/lecture_notes/2260/spr2025/2260-17-Q.pdf). Bowdoin College physics lecture notes. Light-flavour convention.

[7] X. Fan, T. G. Myers, B. A. D. Sukra and G. Gabrielse. [Measurement of the Electron Magnetic Moment](https://arxiv.org/abs/2209.13084). Physical Review Letters 130, 071801 (2023). The magnetic moment supplies an experimental comparison.

[10] Geometry, Granularity and Collapse. [Where, when and what](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/where-when-what-geometry/where-when-what-geometry.html). The same share of one admitted whole, standing patterns and the distinction between a carrier and its physical selection.

[11] Geometry, Granularity and Collapse. [Reconstructing the Standard Model](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/particle-reconstruction/Standard-Model-Reconstruction.html). Article 4.6, §§02–05 and 08. Two right returns, a pair of lowest harmonics, the count of copies and the restricted weak ladder.

[15] Geometry, Granularity and Collapse. [Could a quark itself vibrate differently?](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/from-quarks-to-new-particles/Internal-Excitations.html). Article 5.7. Additional propagation and interaction laws needed for a higher internal mode.

### The two papers in this test

*The Quark Test* starts from the equations and asks which geometric choices recover them. *Reconstructing a Quark* starts from the candidate waves, derives the charges and builds explicit states. Both use the conventions of Articles 2.2–2.4 on charge, spin and colour. Each file can be read offline.
