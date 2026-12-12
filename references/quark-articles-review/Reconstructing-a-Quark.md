# Reconstructing a Quark

**Can we build the up and down quarks before looking up their charges?**

Internal Spaces · Article 06 · 12 December 2026

The equations have the same numbers as in Reconstructing-a-Quark.html. Open that file in a browser to vary the figures.

<a id="spec"></a>

## Section 01 · What would count as building a quark?

Put the measured electric charges of the up and down quarks in a sealed envelope. Give us an internal circle, a spin space, a colour space and the observed assignments of the electron and its neutrino. Could we work out what is in the envelope?

The question has two parts. We need a wave with the right number of components and the right transformations. Then we need to find out whether those transformations fix the electric charge. An arbitrary product of three waves can always be given a name. A reconstruction has to exclude plausible alternatives.

**Reconstruction specification · one generation**

| Specification | Input to the construction | Required output |
| --- | --- | --- |
| Spin | Fundamental rotation mode | Spin one half, two projection values |
| Colour | Normalised triplet on SU(3) | Single-quark Casimir 4/3 and a three-quark singlet |
| Weak partners | One left doublet, two right singlets | One electric unit between the two flavours |
| Charge | Lepton anchor and anomaly cancellation | Two signed charges that agree across chiralities |
| Motion | Relativistic and gauge kinetic laws | One Dirac field per massive flavour in electromagnetic and colour backgrounds |
| Composite checks | Valence combinations uud and udd | Correct charges and admissible spin and colour states |

> **Our target.** Build one generation of quark fields in the proposed geometry. Recover the electric charges, exhibit a normalised joint state, follow one charged transition and assemble the proton and neutron colour factors. Keep the quark masses, flavour mixing and the dynamics of binding outside the list of claimed predictions.

### What is being counted?

A quark field is a relativistic spinor with three colour components. Before electroweak breaking its left and right parts transform differently. We work with the first generation in a one-generation approximation. The symbols up and down refer to the two weak partners. In Nature there are three generations and the weak and mass bases are related by mixing. [1] [2]

Use $Q$ for charge in units of $e\gt 0$, ${Y}_{W}$ for weak hypercharge and ${T}_{W}^{3}$ for the third weak generator. We write the three dimensionless integer labels used in the earlier papers as

**(1)**

$$
y=3{Y}_{W},\quad t=2{T}_{W}^{3},\quad n=3Q,\quad 2n=3t+y
$$

The last equality is the unbroken electroweak generator written in these units. The earlier test obtained it by asking which transformation leaves the Higgs vacuum fixed. Here we take that result as an input. The electric labels of the two quarks are unknown.

<a id="inputs"></a>

## Section 02 · The minimum set of assumptions

**Which assumptions do the work?**

| Ingredient | Reason for including it | What it leaves free |
| --- | --- | --- |
| A complex phase circle | A complete turn quantises the winding. | The occupied winding and physical unit. |
| A spin doublet and commuting weak action | Two spin rows and two weak columns can coexist on one harmonic. | Which chirality has a charged weak current. |
| Three colours and one lepton doublet | Fix how many copies enter the weak consistency condition. | The hypercharge of each doublet. |
| Neutral neutrino and unit weak charge step | Fix the hypercharge convention and the lepton offset. | The quark offset. |
| Mixed weak anomaly cancellation in this generation | Removes the common offset of the quark doublet. | Alternative field content or extra sectors. |
| Higgs doublet and allowed Yukawa terms | Relate the right singlets to the left charges. | The size of every Yukawa coefficient. |

It helps to distinguish three different levels of explanation. The number of colours and the choice of a spin doublet specify the kind of particle we are trying to build. A lepton charge fixes the electrical ruler. A quantum consistency condition will select one common offset for the quark charges. We can remove any one of these inputs and see what freedom returns.

### Why the circle needs care

The first internal space was introduced as an electric phase circle. That is a convenient description of a particle with fixed charge at low energy. A difficulty appears when a single weak transformation has to connect two different electric charges.

If electric charge were an independent number on a separate tensor factor that commuted with every weak operation, a weak ladder step could not change it. But ${T}_{W}^{\pm }$ changes ${T}_{W}^{3}$ by one. With $Q={T}_{W}^{3}+{Y}_{W}/2$ we need

**(2)**

$$
[Q,{T}_{W}^{\pm }]=\pm {T}_{W}^{\pm },\quad [{Y}_{W},{T}_{W}^{\pm }]=0
$$

For a single construction across the transition, use the abelian circle for the integer hypercharge weight $y$ in the unbroken theory. At low energy the electromagnetic circle acts diagonally through that circle and the weak rotation together. This makes the two descriptions compatible at the representation level. It is a modelling choice about the common geometry.

### One electric turn on two factors

Let $\theta$ be a hypercharge angle of period $2\pi$. Its modes are ${e}^{iy\theta }$. Let $\alpha$ be the parameter of electric rotation in units of the smallest chosen electric winding. On a component of weak weight $t$ perform the shift $\theta \mapsto \theta +\alpha /2$ together with the weak transformation ${e}^{i3\alpha {T}_{W}^{3}}$.

**(3)**

$$
{e}^{iy\alpha /2}{e}^{i3t\alpha /2}={e}^{in\alpha },\quad n=\frac{y+3t}{2}
$$

After a full electric turn the two factors can each acquire a minus sign. Their product is single-valued precisely when $y$ and $t$ have the same parity. A weak doublet therefore requires odd $y$ in this construction. A singlet requires even $y$. This proves an integrality rule. We still have infinitely many possible doublets.

<a id="selection"></a>

## Section 03 · The step that fixes the fractions

**Conditional result** Only one mixed anomaly equation is needed once the lepton anchor, field content and electric generator have been fixed.

Call the unknown integer weight of the left quark doublet ${y}_{q}$, and the lepton doublet’s weight ${y}_{l}$. Use a neutral neutrino as the lepton anchor. Since its upper component has $t=1$, the equation $0=(3+{y}_{l})/2$ gives ${y}_{l}=-3$. The lower component then has $n=-3$, the measured electron charge in this convention.

The quark doublet has a common weight and opposite weak projections. Before using any anomaly condition we already know the difference.

**(4)**

$$
{n}_{u}=\frac{{y}_{q}+3}{2},\quad {n}_{d}=\frac{{y}_{q}-3}{2},\quad {n}_{u}-{n}_{d}=3
$$

So a single ladder step changes electric charge by one elementary unit. The entire family ${y}_{q}=1+2k$ for integer $k$ survives. The endpoints both shift by $k/3$ in physical charge units. Knowing exactly what can change does not yet tell us where the pair starts.

### Why a quantum consistency condition enters

The weak interaction treats the left and right components differently. A symmetry of the classical action can fail in the quantum theory through a gauge anomaly. For the conventional four-dimensional chiral gauge theory, the mixed weak–weak–hypercharge anomaly must cancel. We assume this consistency requirement and the specified fermion content, with no extra weak multiplets or separate anomaly-cancelling sector. [1] [8]

For two weak insertions the trace in a fundamental doublet is proportional to $\mathrm{tr}({T}_{W}^{a}{T}_{W}^{b})={\delta }^{ab}/2$. A hypercharge insertion multiplies that trace by the common weight of the doublet. The three colour copies each contribute the same amount. The right-handed weak singlets contribute zero to this particular trace.

**(5)**

$$
{\mathcal{A}}^{ab}\propto \frac{{\delta }^{ab}}{2}(3{y}_{q}+{y}_{l}),\quad 3{y}_{q}+{y}_{l}=0
$$

The missing offset is now fixed.

**(6)**

$$
3{y}_{q}-3=0\quad \Rightarrow \quad {y}_{q}=1
$$

$$
{n}_{u}=2,\quad {n}_{d}=-1\quad \Rightarrow \quad {Q}_{u}=+\frac{2}{3},\quad {Q}_{d}=-\frac{1}{3}
$$

We can open the envelope. The results agree with the standard up-type and down-type assignments. [1] The three came from the multiplicity of the colour wave, the sign from the lepton anchor and the difference from the weak doublet. The circle made the surviving transformations single-valued.

**Experiment 01 · Which doublets survive?**

Change the odd hypercharge weight of the quark pair. Every setting has integer electric windings and the required one-unit spacing. Only one makes the mixed anomaly sum vanish.

-2-10121 eduDown  -1/3Up  2/3Mixed anomaly sum   3yq − 3 = 0Up 2/3, down -1/3. The weak anomaly cancels for this generation.

The sum uses one lepton doublet of weight −3 and three copies of the quark doublet. The alternatives are candidate labels before the full set of constraints.

Anomalies are a quantum field theory input. This is a known charge-quantisation argument expressed through the wave labels of the series. [8] It is useful precisely because we can name the assumption that removes the last ambiguity. An unrestricted collection of standing waves would leave it intact.

### Why the right-handed charges match

The weak singlets on the right need their own circle weights. Write these as ${y}_{u},{y}_{d},{y}_{e}$. Use a Higgs doublet of weight ${y}_{h}=3$ and the usual gauge-invariant Yukawa couplings. The conjugate Higgs has the opposite weight. For an up term ${\bar{q}}_{L}{h}_{c}{u}_{R}$, add the weights $-{y}_{q}-{y}_{h}+{y}_{u}$. For a down term ${\bar{q}}_{L}h{d}_{R}$, add $-{y}_{q}+{y}_{h}+{y}_{d}$. Each sum must vanish.

**(7)**

$$
{y}_{u}={y}_{q}+3=4,\quad {y}_{d}={y}_{q}-3=-2,\quad {y}_{e}={y}_{l}-3=-6
$$

Since the right components have $t=0$, their electric weights are ${y}_{u}/2,{y}_{d}/2,{y}_{e}/2$. They match their left partners. This is what allows a mass term to link left and right components without changing electric charge.

**Recovered weights · n is the electric winding**

| Field | t | y | n | Q in units of e |
| --- | --- | --- | --- | --- |
| Up, left | +1 | 1 | 2 | +2/3 |
| Up, right | 0 | 4 | 2 | +2/3 |
| Down, left | −1 | 1 | −1 | −1/3 |
| Down, right | 0 | −2 | −1 | −1/3 |
| Neutrino, left | +1 | −3 | 0 | 0 |
| Electron, left | −1 | −3 | −3 | −1 |
| Electron, right | 0 | −6 | −3 | −1 |

### Check the remaining anomaly sums for this generation

A right-handed field counts with the opposite chirality sign in these sums. Count the two members of each doublet and the three quark colours. The colour–colour–hypercharge, gravitational–hypercharge and cubic hypercharge coefficients, omitting common factors, are

**(8)**

$$
2{y}_{q}-{y}_{u}-{y}_{d}=2-4+2=0
$$

$$
6{y}_{q}-3{y}_{u}-3{y}_{d}+2{y}_{l}-{y}_{e}=6-12+6-6+6=0
$$

$$
6{y}_{q}^{3}-3{y}_{u}^{3}-3{y}_{d}^{3}+2{y}_{l}^{3}-{y}_{e}^{3}=6-192+24-54+216=0
$$

The pure colour anomaly cancels between equal numbers of left and right triplets. There are four left-handed weak doublets including the three colour copies, an even count for the global weak anomaly. These are checks on the specified generation. They do not rule out other spectra involving additional matter. In a theory with multiple families, cancellation across the whole spectrum need not establish the same condition separately in every family.

<a id="profile"></a>

## Section 04 · Build the wave rather than just listing its labels

**Constructive step** The same internal coordinates support the left doublet and two right singlets. The field values and the retained harmonic families must also be specified.

Write an event as $x\in {M}^{3,1}$. Attach the three internal coordinates

**(9)**

$$
(\theta ,s,g)\in {S}^{1}\times \mathrm{SU}(2)\times \mathrm{SU}(3)
$$

The group factors have dimensions one, three and eight. In this particular model that makes twelve internal coordinates. The wave is supported on these spaces. Its spinor and colour components do not add coordinates. A finite set of coefficients is enough to describe the selected harmonics.

Use product measure $d\Omega =d\theta /(2\pi )\,d{\mu }_{2}(s)\,d{\mu }_{3}(g)$ with both group measures normalised. The internal profiles are basis functions. To discuss ordinary norm calculations we first use complex test coefficients. In an interacting quantum field theory the spacetime coefficients become fermionic fields.

### Assemble the left doublet

For each colour input $a=1,2,3$, arrange the two spin components and two weak partners into a matrix ${L}_{a}(x)$. The rows are spinor components. The columns are up and down. Let ${e}_{a}$ be the corresponding unit colour column. With $\epsilon =i{\sigma }_{y}$, the spin profile of Article 3 is

**(10)**

$$
{L}_{a}=(\begin{matrix}{u}_{1a} & {d}_{1a} \\ {u}_{2a} & {d}_{2a}\end{matrix}),\quad {f}_{L}(s)=\sqrt{2}\,\mathrm{tr}({s}^{\dagger }L\epsilon )
$$

It obeys ${f}_{L}({S}^{-1}sW)={f}_{SL{W}^{T}}(s)$ for a physical spin rotation $S$ and weak rotation $W$. This follows from cyclicity of the trace and ${W}^{T}\epsilon W=\epsilon$. The colour wave is $g{e}_{a}$. Combine them at the same event.

**(11)**

$$
{\Psi }_{L}(x,\theta ,s,g)={e}^{i{y}_{q}\theta }{\sum }_{a=1}^{3}{f}_{{L}_{a}(x)}(s)\,g{e}_{a}
$$

This formula has twelve complex coefficients at each event. There are two spin components, two weak columns and three colours. It allows arbitrary superpositions, including states in which the colour and weak factors cannot be separated into a single product.

### Check the normalisation and recover the coefficients

For the fundamental spin matrix, invariance gives $\int {s}_{ij}^{*}{s}_{kl}\,d{\mu }_{2}={\delta }_{ik}{\delta }_{jl}/2$. Unitarity of $\epsilon$ then gives the first identity below. Multiplying by the conjugate colour and circle profiles removes the other indices.

**(12)**

$$
\int {f}_{L}^{*}{f}_{M}\,d{\mu }_{2}=\mathrm{tr}({L}^{\dagger }M)
$$

$$
\int {\Psi }_{L}^{\dagger }{\Psi }_{L}\,d\Omega ={\sum }_{a}\mathrm{tr}({L}_{a}^{\dagger }{L}_{a})
$$

There is a direct inverse, which rules out a hidden loss of information in the map.

**(13)**

$$
{L}_{b}=\sqrt{2}[\int s\,{e}^{-i{y}_{q}\theta }(g{e}_{b}{)}^{\dagger }{\Psi }_{L}\,d\Omega ]{\epsilon }^{\dagger }
$$

Indeed, the colour product gives ${\delta }_{ab}$ and the remaining spin integral gives ${L}_{b}\epsilon /\sqrt{2}$. Multiplication by $\sqrt{2}{\epsilon }^{\dagger }$ completes the recovery. Two different coefficient arrays cannot produce the same internal wave.

### Assemble the right singlets

A scalar function of $s$ invariant under all right translations is constant. It cannot change sign under a left turn. We therefore use the two-component fibre from Article 3, whose rotation law is $F(s)\mapsto SF({S}^{-1}sW)$. A constant column $r$ transforms as $Sr$ and has no weak index.

**(14)**

$$
{\Psi }_{uR}={e}^{4i\theta }{\sum }_{a}{r}_{u,a}(x)\otimes g{e}_{a}
$$

$$
{\Psi }_{dR}={e}^{-2i\theta }{\sum }_{a}{r}_{d,a}(x)\otimes g{e}_{a}
$$

The complete matter profile is the direct sum ${\Psi }_{L}\oplus {\Psi }_{uR}\oplus {\Psi }_{dR}$. Its three blocks live in the appropriate scalar or spinor-valued spaces. We have neither introduced a fourth internal coordinate family nor identified left and right chirality with literal directions on the sphere. We explicitly chose the two Weyl transformation laws under spacetime boosts.

### A single component you can evaluate

Take the left up state with first spin component and first colour label. Set ${L}_{1}={E}_{11}$ and all other coefficients to zero. Only one spin matrix entry survives the trace.

**(15)**

$$
{\Psi }_{u,1,r}=\sqrt{2}\,{e}^{i\theta }{s}_{12}^{*}\,g{e}_{1},\quad \int \Vert {\Psi }_{u,1,r}{\Vert }^{2}\,d\Omega =1
$$

A physical $2\pi$ turn changes the sign. A full electric turn gives ${e}^{2i(2\pi )}=1$. A colour rotation mixing the first two columns produces a superposition of two colour labels. None of these transformations by itself changes the intrinsic spin magnitude. The state is a test basis vector, not a preparation protocol for an isolated quark.

<a id="motion"></a>

## Section 05 · Give the reconstructed wave a spacetime law

**Dynamics** The mode map preserves inner products. Its spacetime evolution still requires a kinetic term and interactions.

A right translation of the colour argument sends $g$ to $gU$. It replaces the three input coefficients by a triplet transformed by $U$. The circle shift and the two spin actions work the same way on their respective indices. Promote the weak, hypercharge and colour basis choices to local spacetime choices and supply comparison fields.

For the left coefficient column, suppressing unaffected identity matrices, the conventional covariant derivative is [1] [2]

**(16)**

$$
{D}_{\mu }{q}_{L}=[{\partial }_{\mu }+i{g}_{1}\frac{{y}_{q}}{6}{B}_{\mu }+i{g}_{2}{W}_{\mu }^{j}{T}_{W}^{j}+i{g}_{s}{G}_{\mu }^{a}{T}_{c}^{a}]{q}_{L}
$$

The denominator six comes from ${Y}_{W}/2=y/6$. Here ${B}_{\mu }$ is the hypercharge field. For the right up and down states remove the weak term and use ${y}_{u}$ or ${y}_{d}$. The spin matrices act on a separate index. In a fixed flat laboratory frame they enter the Weyl kinetic equations.

### Follow one quark through symmetry breaking

After the Higgs field acquires a vacuum expectation value $v/\sqrt{2}$, the Yukawa coupling ${\kappa }_{f}$ gives a mass ${m}_{f}=|{\kappa }_{f}|v/\sqrt{2}$ in this one-family model. This fixes the form of a mass term. It leaves its numerical value undetermined. The photon is the combination ${A}_{\mu }=\mathrm{sin}{\theta }_{W}{W}_{\mu }^{3}+\mathrm{cos}{\theta }_{W}{B}_{\mu }$ with $e={g}_{2}\mathrm{sin}{\theta }_{W}={g}_{1}\mathrm{cos}{\theta }_{W}$. Its coefficient reduces to

**(17)**

$$
{g}_{2}{T}_{W}^{3}\mathrm{sin}{\theta }_{W}+{g}_{1}\frac{y}{6}\mathrm{cos}{\theta }_{W}=e({T}_{W}^{3}+\frac{y}{6})=eQ
$$

This shows how two different circle frequencies in the unbroken description give the same electromagnetic coupling to left and right parts of a massive up quark. For the left part $1/2+1/6=2/3$. For the right part $0+4/6=2/3$. Treating the hypercharge winding itself as the observed electric charge would have failed this check.

With charged and neutral weak backgrounds set to zero, the two chiralities have a common derivative ${D}_{\mu }^{(f)}$. The coupled Weyl equations then combine into the matter equation of Article 5.

**(18)**

$$
i{\bar{\sigma }}^{\mu }{D}_{\mu }^{(f)}{f}_{L}={m}_{f}{f}_{R},\quad i{\sigma }^{\mu }{D}_{\mu }^{(f)}{f}_{R}={m}_{f}{f}_{L}
$$

$$
[i{\gamma }^{\mu }({\partial }_{\mu }+ie{Q}_{f}{A}_{\mu }+i{g}_{s}{G}_{\mu }^{a}{T}_{c}^{a})-{m}_{f}]{\psi }_{f}=0
$$

Here ${\sigma }^{\mu }=(I,{\sigma }_{i})$, ${\bar{\sigma }}^{\mu }=(I,-{\sigma }_{i})$ and ${\psi }_{f}=({f}_{L},{f}_{R}{)}^{T}$ in the chiral basis. The same construction gives each of the two flavours. It does not equate their masses. Those depend on independently supplied Yukawa coefficients.

### Follow a charged transition

The weak raising matrix ${T}_{W}^{+}$ sends the lower column to the upper one. Its action on the electric winding is $[n,{T}_{W}^{+}]=3{T}_{W}^{+}$. The down component gains one elementary charge when it becomes an up component. In neutron beta decay the complementary current creates an electron and an electron antineutrino. In integer electric units,

**(19)**

$$
{n}_{d}={n}_{u}+{n}_{e}+{n}_{\bar{\nu }},\quad -1=2-3+0
$$

This is a selection and conservation check. Calculating the neutron lifetime would also require the weak interaction scale, mixing, hadronic matrix elements and corrections. The previous spin article discusses these currents in more detail.

<a id="composite"></a>

## Section 06 · Do three reconstructed quarks make a proton?

Build the alternating colour wave with components ${C}_{abc}={\epsilon }_{abc}/\sqrt{6}$. Its six nonzero terms have equal magnitudes and alternating signs. Under a common colour rotation,

**(20)**

$$
{\sum }_{a,b,c}{U}_{ia}{U}_{jb}{U}_{kc}{C}_{abc}=\mathrm{det}(U){C}_{ijk}={C}_{ijk}
$$

Differentiating at the identity gives $({T}_{1}^{a}+{T}_{2}^{a}+{T}_{3}^{a})C=0$ for every generator, with the subscripts specifying which quark it acts on. The total Casimir vanishes although the individual Casimir of each quark is $4/3$. In the internal profile the same cancellation happens pointwise because $\mathrm{det}(g)=1$.

Now combine two up quarks with one down, then one up with two down. No proton or neutron charge was used to determine the quark hypercharge.

**(21)**

$$
{Q}_{uud}=2(2/3)-1/3=+1,\quad {Q}_{udd}=2/3-2(1/3)=0
$$

The resulting colour and electric assignments agree with those of a proton and a neutron. To specify a ground-state nucleon one must also couple the spin and flavour amplitudes correctly. The same valence content can describe another hadron. For example $uud$ can occur in either a proton or a ${\Delta }^{+}$. [5]

### Why three spin halves can give a spin half

For a fixed set of three spin labels write the two-up one-down basis at total projection $+\hbar /2$. The completely symmetric sum has total spin $3/2$. A normalised state orthogonal to it is

**(22)**

$$
\chi =\frac{2|\uparrow \uparrow \downarrow \rangle -|\uparrow \downarrow \uparrow \rangle -|\downarrow \uparrow \uparrow \rangle }{\sqrt{6}}
$$

The total raising operator takes each ket to the same all-up ket. Its coefficient is proportional to $2-1-1=0$. Since this nonzero state has projection $+\hbar /2$ and cannot be raised, it has spin $1/2$. This constructs one spin component. For a ground-state nucleon the spin and flavour parts must be combined with the appropriate permutation symmetry. We can now carry out that step.

### Assemble a symmetric spin–flavour state

There is a short construction that finishes the symmetry check for a proton in the three-quark, symmetric spatial ground-state model. Let $|j,k\rangle$ label an ordered three-quark basis vector. The down *flavour* is at position $j$. The down *spin* is at position $k$. The other two flavours are up and the other two spins point up. These are nine different states, including the three in which the two labels coincide.

**(23)**

$$
|p,\uparrow {\rangle }_{\mathrm{sf}}=\frac{1}{\sqrt{18}}{\sum }_{j,k=1}^{3}(3{\delta }_{jk}-1)|j,k\rangle
$$

Three coefficients are two and six are minus one. Their squared sum is eighteen. The coefficient depends only on whether the two positions agree, so simultaneous permutations of the three quarks leave the spin–flavour wave unchanged. Each row sums to zero. Raising the spin therefore annihilates the state, just as in the three-term example. Each column also sums to zero, giving the corresponding strong-isospin check in the ideal up–down symmetry limit.

Multiply by the normalised alternating colour tensor and a normalised symmetric spatial wave. The complete valence state is now antisymmetric under every exchange. Interchanging up and down flavours gives the neutron partner up to a phase. We have built an explicit admissible quark-model state. A physical nucleon also has gluonic and sea-quark contributions, and we have not solved for its spatial profile. [5]

### A check on how much the charges really tell us

Repeat the mixed anomaly calculation for an odd number ${N}_{c}\ge 3$ of colours. For this comparison allow the integer normalisation of the circle to change with ${N}_{c}$. Keep the lepton doublet at ${Y}_{l}=-1$. Then ${N}_{c}{Y}_{q}+{Y}_{l}=0$ and

**(24)**

$$
{Q}_{u}=\frac{1}{2}(1+\frac{1}{{N}_{c}}),\quad {Q}_{d}=\frac{1}{2}(-1+\frac{1}{{N}_{c}})
$$

An ${N}_{c}$-quark baryon with $({N}_{c}+1)/2$ up and $({N}_{c}-1)/2$ down quarks still has charge one. Interchanging the counts gives charge zero. Thus proton-like and neutron-like charges alone cannot determine the number of colours. The independent colour evidence in Article 4 is doing real work.

<a id="alternative"></a>

## Section 07 · A second motion law that the labels cannot exclude

**Discriminating calculation** The same local spin, colour and charge assignments can give different motion if the retained space varies with position.

The earlier Schrödinger test kept the rest state fixed and varied the rule for motion. We can repeat that experiment here. This time hold the internal representation fixed and let its embedding in the full wave space vary along a laboratory coordinate $x$.

Take two orthogonal copies of a triplet on the same colour support. The first maps $z$ to $gz$. The second maps it to $Jgz$ with $J=\mathrm{diag}(1,\zeta ,{\zeta }^{2})$ and $\zeta ={e}^{2\pi i/3}$. Orthogonality follows by invariant averaging since $\int {g}^{\dagger }Jg\,d\mu =I\,\mathrm{tr}(J)/3=0$. Denote the two maps by $Y,Z$. Vary a real mixing angle $\theta (x)$ (a new parameter distinct from the circle coordinate above) and define

**(25)**

$$
V(x)=Y\mathrm{cos}\theta (x)+Z\mathrm{sin}\theta (x),\quad {V}^{\dagger }V=I
$$

$$
{V}^{\dagger }V'=0,\quad V{'}^{\dagger }V'=(\theta '{)}^{2}I
$$

The two copies transform in exactly the same way under a right colour rotation. Changing their relative weight leaves the colour label unchanged. Spin and charge can be spectators. The induced connection here is zero. Is motion therefore free?

### Law A · compare the retained coefficients

Take the covariant derivative on the retained amplitudes as fundamental, then square it to define the kinetic term. Since the connection vanishes the result is free motion.

**(26)**

$$
{H}_{A}=-\frac{{\hbar }^{2}}{2m}({\partial }_{x}+{V}^{\dagger }V'{)}^{2}=-\frac{{\hbar }^{2}}{2m}{\partial }_{x}^{2}
$$

### Law B · move the whole profile, then project

Instead give the full wave $V(x)\psi (x)$ the ordinary spatial kinetic energy and restrict its quadratic form to the allowed family. Differentiating ${V}^{\dagger }V'=0$ gives ${V}^{\dagger }V''=-V{'}^{\dagger }V'$. The new term survives.

**(27)**

$$
{H}_{B}\psi =-\frac{{\hbar }^{2}}{2m}{V}^{\dagger }{\partial }_{x}^{2}(V\psi )
$$

$$
={H}_{A}\psi +\frac{{\hbar }^{2}}{2m}(\theta '{)}^{2}\psi
$$

The added energy is the cost of changing the profile in directions missed by the projected first derivative. This is a version of the geometric scalar potential familiar in projected quantum dynamics. [9] It can arise even though the gauge connection vanishes.

### A worked transmission test

Let the angle be constant outside an interval of length $L$ and increase linearly by $\Theta$ across the interval. Law B gives a rectangular barrier of height ${V}_{0}={\hbar }^{2}{\Theta }^{2}/(2m{L}^{2})$. The envelope obeys the usual continuity conditions at both ends. With incident energy $E={\hbar }^{2}{k}^{2}/(2m)$ write $u=kL$ and ${w}^{2}={u}^{2}-{\Theta }^{2}$. Matching the plane waves gives

**(28)**

$$
{\mathcal{T}}_{A}=1,\quad {\mathcal{T}}_{B}=[1+\frac{{\Theta }^{4}}{4{u}^{2}}(\frac{\mathrm{sin}w}{w}{)}^{2}{]}^{-1}
$$

### Check the matching at the two interfaces

Use the state vector $(\psi ,L\psi '{)}^{T}$. Inside the barrier its transfer matrix between the ends is

**(29)**

$$
M=(\begin{matrix}\mathrm{cos}w & S(w) \\ -{w}^{2}S(w) & \mathrm{cos}w\end{matrix}),\quad S(w)=\frac{\mathrm{sin}w}{w}
$$

The incoming and reflected waves give $(1+r,iu(1-r){)}^{T}$ at the first boundary. A transmitted wave has $(z,iuz{)}^{T}$ at the other boundary, with its phase referenced to that boundary. Multiplication by $M$ and elimination of $r$ give

**(30)**

$$
z=\frac{2iu}{2iu\mathrm{cos}w+({u}^{2}+{w}^{2})S(w)}
$$

Both exterior regions have the same wave number. Thus the transmitted fraction is $|z{|}^{2}$. Use ${\mathrm{cos}}^{2}w+{w}^{2}S(w{)}^{2}=1$ and ${u}^{2}-{w}^{2}={\Theta }^{2}$ to obtain the stated expression. The limit of the matrix at threshold has rows $(1,1)$ and $(0,1)$.

Below the barrier $w$ is imaginary and the sine ratio becomes $\mathrm{sinh}|w|/|w|$. At threshold its limit is one. With $\Theta =\pi /2$ and $kL=\pi /2$, the predicted transmissions are unity and $1/(1+{\pi }^{2}/16)\approx 0.6185$.

**Experiment 02 · Same labels, different transmission**

The profile turns through π/2 inside the interval. Vary the incident wave number while keeping the internal labels unchanged.

00.510π/2π3π/22πIncident wave number × width, kLLaw A transmits 100%. Law B transmits 61.85%. Here the kinetic energy equals the barrier height.

The vertical axis is the transmitted fraction. The pale line at π/2 marks the barrier threshold. The oscillations above threshold follow from interference between the two interfaces.

This is a controlled comparison between two effective motion laws. The second uses the constrained kinetic form, with no independent population of the discarded family. A finite dynamical gap could add corrections. The calculation suggests a test in a controllable multicomponent wave system. It is not a proposal to send a free quark through a barrier or a claim of a measured effect in QCD.

<a id="review"></a>

## Section 08 · What have we reconstructed?

**Review of the proof chain**

| Claim | Status | What the argument requires |
| --- | --- | --- |
| Three internal supports | Chosen | The same coordinates can support inequivalent field profiles. |
| Charge difference | Derived | The electroweak doublet and electric generator fix the separation. |
| Absolute charges | Conditional | The neutral lepton and quantum consistency condition fix the offset for this field list. |
| Left wave and inverse | Constructed | The internal norm map recovers all twelve complex coefficients. |
| Massive quark fields | Matched | Weyl dynamics and Higgs couplings are supplied. The masses are free. |
| Proton and neutron labels | Recovered | A spin, flavour and colour model is possible. Binding, radii and masses remain open. |
| Different motion laws | Derived for a toy model | The kinetic rule changes the scattering result even at fixed labels. A microscopic selection rule remains open. |

We can now point to a particular normalised internal wave, take its spin projection, identify its colour representation and derive its electric charge using a stated quantum consistency condition. The right-handed construction and Higgs vacuum give a second check on that charge. The resulting fields have the required index structure for the usual quark equation.

The most important unresolved choice is how the geometry moves. The distinction between the two kinetic laws is one the list of quark properties cannot settle. A microscopic theory would have to specify which full waves are allowed to move, how the other modes are excluded and whether the energy of those discarded directions survives in the observable equation.

<a id="reproduction"></a>

## Appendix A · Formal checks and reproducibility

All source code below is included in this document. Expand a panel to read or save the file. The numerical checks use only the Python standard library. The claim register contains the assumptions, scope, sources and checksums for independent review.

### What the two documents check together

The shared Lean file checks eleven algebraic statements. These concern the electric winding, charge selection, the matching of chiral partners, anomaly arithmetic, charges of composites and the finite spin–flavour coefficients. The inputs to the selection argument include the anomaly condition itself. No formal proof is claimed for the physical premises or the field equations.

~~~
lean +leanprover/lean4:v4.37.0-rc1 -j1 QuarkChecks.lean
python reproduce.py
~~~

The Python file checks the Pauli and colour matrices, the Dirac dispersion relation, both colour singlets and the inverse of the triplet wave map. It also matches wave amplitudes at two boundaries independently of the closed transmission formula. The eight signed quaternion axes integrate the quadratic spin moments exactly by symmetry. These computations test consistency within the stated models.

<a id="reading"></a>

## Appendix B · Sources and project context

[1] Particle Data Group. [Electroweak Model and Constraints on New Physics](https://pdg.lbl.gov/2024/reviews/rpp2024-rev-standard-model.pdf). Review of Particle Physics (2024), §10. Weak doublets, hypercharge, neutral mixing and the Higgs vacuum.

[2] Particle Data Group. [Quantum Chromodynamics](https://pdg.lbl.gov/2024/reviews/rpp2024-rev-qcd.pdf). Review of Particle Physics (2024), §9. Quark and gluon fields, covariant derivatives and colour.

[5] Particle Data Group. [Quark Model](https://pdg.lbl.gov/2024/reviews/rpp2024-rev-quark-model.pdf). Review of Particle Physics (2024). Quark assignments, colour and spin–flavour symmetry.

[8] R. Foot, H. Lew and R. R. Volkas. [Electric Charge Quantization](https://arxiv.org/abs/hep-ph/9209259). The role of chiral matter, anomalies and additional assumptions in fixing charge.

[9] J. Dalibard, F. Gerbier, G. Juzeliūnas and P. Öhberg. [Artificial gauge potentials for neutral atoms](https://arxiv.org/abs/1008.5378). Reviews of Modern Physics 83, 1523 (2011). Projected dynamics and geometric scalar potentials. The barrier here is an illustrative calculation.

### The two papers in this test

*The Quark Test* starts from the equations and asks which geometric choices recover them. *Reconstructing a Quark* starts from the candidate waves, derives the charges and builds explicit states. Both use the conventions of Articles 2–4 on charge, spin and colour. Each file can be read offline.
