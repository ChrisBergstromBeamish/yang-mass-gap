# What quantised waves on continuous spacetime can determine

Use units with \(c=\hbar=1\). A mode can require a whole quantum of excitation even when the available quantum energies have infimum zero. To see the distinction in a relativistic model we can compute the integral in the question directly.

**Result.** For every \(m>0\) there are two local scalar quantum fields on Minkowski space with integer occupation numbers and countably many sharp rest masses. In one theory every excited state costs at least \(m\). In the other there are excitations below every positive energy. Their Euclidean two-point functions have the same leading short-distance singularity, and their difference extends smoothly through coincidence with **every derivative zero there**. The result concerns the two-point asymptotics of one field. Neither theory is proposed as Yang–Mills.

The construction gives a stringent test for a continuum proof. An independent argument from the nonabelian dynamics must select the spectrum. The final two sections give tests on the proposed local observables themselves.

## 1. The integral and the physical space

**What can be sharp?** In any strongly continuous unitary representation of the Poincaré group, the time generator on the full space has no normalisable eigenvector of energy \(E>0\). To see this, suppose \(\psi\) is such a unit vector. Its joint translation spectral measure is supported on \(p_0=E\). Under a boost of rapidity \(t\) in direction 1 with \(p'_0=p_0\cosh t+p_1\sinh t\), the part still on the same energy plane comes from

\[
 p_1=-E\tanh(t/2)\qquad (t\ne0).
\]

The slices for distinct \(t\) are disjoint. A finite measure gives positive weight to at most countably many of them. Thus for a sequence of boosts tending to the identity the boosted vector has zero projection onto the original energy eigenspace. This contradicts strong continuity. A sharp invariant mass is entirely consistent with this proof since a boost stays on the same mass shell. So is a positive lower spectral edge.

**An explicit model.** We can now calculate which part of the spectrum actually contributes to a preparation.

Let \(s\) denote mass squared. For a positive measure \(\rho\) on \([0,\infty)\) of at most polynomial cumulative growth, take the symmetric Fock space over

\[
 \mathcal K_\rho=L^2\!\left(\rho(ds)\,
 \frac{d^3p}{(2\pi)^3 2\omega_s(p)}\right),
 \qquad \omega_s(p)=\sqrt{|p|^2+s}.
\]

The Hamiltonian on the \(n\)-quantum sector multiplies by \(\sum_{i=1}^n\omega_{s_i}(p_i)\). For a Schwartz test \(f\) put \(Kf(s,p)=\widehat f(\omega_s(p),p)\). The real scalar field acts by
\(\phi(f)=a^*(Kf)+a(K\bar f)\), with the annihilator antilinear. The finite-particle domain is invariant. Rapid decay gives continuous smearing in the one-particle norm. At small momentum even the upper bound \(1/|p|\) for \(1/\omega_s\) is locally integrable. The usual creation and annihilation bounds then give tempered matrix elements there.

These are generalized free fields. Each mass shell carries its positive-energy scalar representation, and the commutator is the mass integral of free scalar commutators, each zero at spacelike separation by finite propagation speed. The integral converges on tests by the same rapid decay. The spectral measure in four-momentum is locally finite, and restrictions of Schwartz functions are dense in its \(L^2\) space by density of smooth compactly supported functions. The parametrisation is one-to-one almost everywhere since \(s=p_0^2-|p|^2\). Thus \(Kf\) span densely. Products on the vacuum generate all sectors by subtracting contractions. The vacuum is the unique zero-energy vector since \(\omega_s>0\) almost everywhere. It follows on the **whole generated space** that

\[
 \inf\operatorname{spec}(H|_{\Omega^\perp})
 = \inf_{s\in\operatorname{supp}\rho}\sqrt{s}.
\]

Indeed this is a lower bound on every nonempty sector, and one-particle packets near the lowest masses and small momentum approach it.

For the normalisable preparation \(\psi_\tau(s,p)=e^{-\tau\omega_s(p)}\), \(\tau>0\), the actual cumulative spectral weight is

\[
 \boxed{\displaystyle
 \langle\psi_\tau,{\bf1}_{(0,E]}(H)\psi_\tau\rangle
 = \int_0^E e^{-2\tau u} w_\rho(u)\,du,\qquad
 w_\rho(u)=\frac{1}{4\pi^2}
 \int_{[0,u^2]}\sqrt{u^2-s}\,\rho(ds).}
\]

This follows by changing variables from \(|p|\) to \(u=\omega_s\). The exponential makes the total integral finite. For a nonzero positive mass measure every open interval above the lower edge receives weight. Even a single sharp rest mass gives a continuous energy distribution because spatial momentum varies. The Euclidean two-point function at separation \(r>0\) is \(C_\rho(r)=\int_0^\infty e^{-ru}w_\rho(u)\,du\), obtained by imaginary-time propagation. No coincident point vector is used.

## 2. A pair with identical short-distance expansions

Fix an independent reference scale \(\Lambda>0\) and a coefficient \(A>0\). Give both theories the discrete background measure

\[
 \rho_*(ds)= A m^6\sum_{j\ge1}
 \frac{j^2}{\log^2(e+jm^2/\Lambda^2)}\,\delta_{jm^2}(ds).
\]

Here \(\delta_a\) is a unit point mass at \(a\). To change the threshold while preserving all short-distance powers, define

\[
 P(z)=\prod_{j\ge0}(1-2^{-j}z)^2,\qquad
 B(z)=\frac{P(z)}{8z-1}=\sum_{n\in\mathbb Z} b_n z^n
 \quad (|z|>1/8).
\]

The product converges locally uniformly to an entire function by summability of \(2^{-j}\). The coefficients are real. Subtracting the pole term \(P(1/8)/(8z-1)\) leaves an entire function, so

\[
 b_{-k}=8^{-k}P(1/8)>0\quad(k\ge1),
 \qquad \sum_{n\ge0}|b_n|R^n<\infty\quad(R>0).
\]

Set \(s_n=m^2 2^n\), \(\nu=m^6\sum_n b_n\delta_{s_n}\) and let \(\nu^+,\nu^-\) be its positive and negative parts. Form two **positive** spectral measures

\[
 \rho_{\rm low}=\rho_*+\nu^+,\qquad
 \rho_{\rm gap}=\rho_*+\nu^-.
\]

Only the first has masses below \(m\), namely \(m2^{-k/2}\) for all \(k\ge1\). Each measure has polynomial growth. The formula in §1 gives zero cumulative weight up to \(m\) for the second and strictly positive weight at every \(E>0\) for the first. In fact for the first measure the weight is bounded above and below by positive constants times \(E^8\) as \(E\downarrow0\). The low-mass atoms have weights proportional to \(s_n^3\). Their total up to \(u^2\) is of order \(u^6\), and the same order holds up to \(u^2/2\), where the square root in \(w\) is at least \(u/\sqrt2\). Thus \(w\) is of order \(u^7\).

### Why every power agrees

The double zeros \(B(2^k)=B'(2^k)=0\) give, for every integer \(k\ge0\),

\[
 \int s^k\,d\nu=0,\qquad
 \int s^k\log(s/m^2)\,d\nu=0 .
\]

Termwise evaluation and differentiation are justified by absolute convergence on compact subannuli. All absolute moments used here are finite, including \(\int s^{-1}d|\nu|\).

To see the significance of *both* cancellations define \(D(Q)=\int (Q+s)^{-1}\,d\nu(s)\) for \(Q\ge0\). Only the difference measure is used in this unsubtracted integral. It is bounded at zero and decays faster than every power at infinity. Indeed the finite geometric expansion with remainder gives, for \(Q>0\),

\[
 D(Q)=(-1)^N Q^{-N}\int\frac{s^N}{Q+s}\,d\nu(s).
\]

Consequently the inverse four-dimensional Euclidean Fourier transform of \(D(|q|^2)\) is smooth with all derivatives obtained under the integral. Away from coincidence it equals \(C_{\rm low}-C_{\rm gap}\). For each mass, integration in the time momentum gives \(e^{-r\omega_s}/(2\omega_s)\) on the time axis. The identity passes through the signed mass integral as a distribution by domination by \(|q|^{-2}\|\nu\|_{\rm TV}\) on Schwartz tests, and away from the origin the position kernels are dominated on compact sets by the massless kernel \(1/(4\pi^2 r^2)\).

Odd Fourier moments vanish by symmetry. For derivatives of total even degree \(2k\), polar coordinates reduce every component at zero to a constant times

\[
 \begin{aligned}
 \int_0^\infty Q^{k+1}D(Q)\,dQ
 &=(-1)^{k+1}\lim_{L\to\infty}
 \int s^{k+1}\log\!\frac{L+s}{s}\,d\nu(s)\\ 
 &=0 .
 \end{aligned}
\]

The first line uses the remainder formula with \(N=k+1\) and Fubini at finite \(L\). Split the logarithm into \(\log(L/m^2)-\log(s/m^2)+\log(1+s/L)\). The first two terms integrate to zero. The last contributes at most \(L^{-1}\int s^{k+2}d|\nu|\). This proves smooth flatness and hence a difference \(O(r^N)\) for every \(N\). The functions differ at nonzero separations. Exact data for all positive times would determine the Laplace measure. A complete asymptotic expansion at zero can lose that information.

### What singularity was matched?

For both fields one obtains

\[
 C_\rho(r)\sim \frac{192A}{\pi^2}
 \frac{1}{r^8\log^2(1/(r^2\Lambda^2))}
 \qquad (r\downarrow0).
\]

For clarity, put \(J=u^2/m^2\). The sum for \(w_*(u)\), divided by \(Au^7/[4\pi^2\log^2(u^2/\Lambda^2)]\), is a Riemann sum for \(\int_0^1 x^2\sqrt{1-x}\,dx=16/105\). The indices \(j\le\sqrt J\) contribute \(O(J^{-3/2}\log^2 J)\). Above them the ratio of squared logarithms is uniformly bounded and tends uniformly to one on \(j/J\ge\epsilon>0\). The finite measures \(\nu^\pm\) add only \(O(u)\) to \(w\). Substitution \(v=ru\) in the Laplace integral now gives the extra factor \(7!\). In detail, in fixed units the portion \(u<r^{-1/2}\) is negligible by \(w(u)=O(u+u^7)\), and above it the rescaled integrand is bounded by a constant times \(e^{-v}v^7\).

This power and logarithm imitate the leading perturbative prediction for the scalar stress-tensor trace in pure Yang–Mills. In canonical normalisation its leading coefficient multiplies \(F^2\) by a factor of order \(g^2\), with \(g^2(1/r)\) of order \(1/\log(1/(r^2\Lambda^2))\). We chose the tail to make this comparison demanding. No claim is made that the common expansion matches all Yang–Mills coefficients or that these scalar fields are stress tensors.

## 3. A four-point check on the identification

A linear combination of independent Gaussian modes remains Gaussian. Could it represent the local curvature scalar itself? The leading perturbative comparison already distinguishes them at separated points, even though the leading gauge field is Gaussian.

Use canonical free gauge fields with \(d=\dim\mathfrak g\) colours and take \(Q=\sum_{a,\mu,\nu}:F^a_{\mu\nu}F^a_{\mu\nu}:\) at linear order in the curvature. Here normal ordering removes self-contractions. At distinct times \(t_i\) with common spatial position let \(r_{ij}=|t_i-t_j|\). Differentiating the free Euclidean potential contraction \(\delta^{ab}\delta_{\mu\nu}/(4\pi^2|x|^2)\) in the two curls gives a diagonal contraction for the \(6d\) independent-index components \(X_A=F^a_{\mu\nu}\), \(\mu<\nu\),

\[
 \langle X_A(i)X_B(j)\rangle =
 \frac{\delta_{AB}\sigma_A}{\pi^2r_{ij}^4},
 \quad \sigma_A=
 \begin{cases}
 +1 & \text{two spatial indices},\\ 
 -1 & \text{one time index}.
 \end{cases}
\]

Indeed the spatial and time diagonal second derivatives of the scalar propagator on this axis are respectively \(-1/(2\pi^2r^4)\) and \(3/(2\pi^2r^4)\), and the curl contraction takes minus their appropriate pairwise sum. There is no assumption of positivity for the gauge potential. Since \(Q=2\sum_A:X_A^2:\), Wick contraction yields

\[
 \langle Q_1 Q_2\rangle_c=\frac{48d}{\pi^4r_{12}^8},\qquad
 \langle Q_1 Q_2 Q_3 Q_4\rangle_c
 =\frac{1536d}{\pi^8}\sum_{\mathcal C}
 \prod_{ij\in\mathcal C} r_{ij}^{-4}>0.
\]

The sum runs over the three undirected four-cycles. Each connected pairing makes one such cycle with a single component label, \(2^4\) choices of legs and \(2^4\) from the normalisation of \(Q\). The four signs multiply to one. Under common rescaling, any common leading multiplicative factor per insertion cancels in the ratio to \(\langle Q_1Q_2\rangle_c\langle Q_3Q_4\rangle_c\). This gives a nonzero tree-level target for that ratio. A generalized free **scalar** has exactly zero connected four-point function. Contact terms cannot change this test at distinct points.

The same computation also tests the strictly free, massless gauge-mode proposal with the quadratic observable retained. The global colour singlet \(Q\) has a separated two-point function \(48d/(\pi^4r^8)\) in that theory. Its Euclidean time spectral density is \(48d\,u^7/(7!\pi^4)\) by the elementary Laplace integral. Positive-time damping on each side makes it a finite vector measure, still positive below every cutoff. Equivalently one can approximate a point at positive Euclidean time by smooth test functions. Their reflected inner products converge by smoothness at the positive separation, giving a Cauchy sequence of vectors. Thus this free singlet sector is gapless too. Global colour invariance in the free model does not implement the interacting local Gauss law.

## 4. Can smooth random overlaps supply point fields?

There is a separate obstruction for literal point readings. Assume a real, reflection-even Euclidean scalar \(X(x)\) on \(\mathbb R^4\) is stationary, rotation invariant and mean-square continuous, with finite point variance. Centre it and write \(f(|x-y|)=\mathbb E[X(x)X(y)]\). Assume reflection positivity for these readings, meaning the matrix with entries \(f(|\theta x_i-x_j|)\) is positive semidefinite for positive-time points, where \(\theta\) reverses Euclidean time. Then \(X(x)=X(y)\) in mean square for all pairs. If the connected covariance clusters, the centred field is zero.

**Proof.** Smear spatially on each slice by the same normalised Gaussian whose autocorrelation is \(c_a e^{-a|z|^2}\), for any \(a>0\). The new covariance at time difference \(t\) is

\[
 F_a(t)=4\pi c_a e^{at^2}\int_t^\infty
 f(u)e^{-au^2}u\sqrt{u^2-t^2}\,du,\quad t\ge0.
\]

This is the radial integral with \(u^2=t^2+|z|^2\). Boundedness of \(f\) follows by Cauchy–Schwarz. Smearing preserves the positive matrix property by approximation. Applying it to two times \(s/2,t/2\) with coefficients \(1,-1\) gives midpoint convexity of \(F_a\) on the positive half-line, hence convexity by continuity. But \(F_a(t)-F_a(0)=O(t^2)\). The lost interval costs \(O(t^3)\), and for \(u\ge t\) the inequality \(0\le u^2-u\sqrt{u^2-t^2}\le t^2\) controls the remainder. The bounded convex function has right derivative zero at zero, so it is constant. Taking \(a\to\infty\) gives \(f(t)=f(0)\) by the spatial approximate identity. The variance of any difference is therefore zero. This proves the assertion.

For a smooth random connection consider the bounded scalar \(X=h(\sum_{\mu<\nu}\|F_{\mu\nu}\|^2)\) with \(h(v)=v/(1+v)\). Sample continuity implies mean-square continuity by bounded convergence. The proof applies **if** the law is Euclidean invariant and reflection positive on an observable algebra containing these local readings or their reflected \(L^2\)-limits. Finite-link positivity alone does not establish those hypotheses. This excludes spatial variation of that literal scalar under these premises. The theorem says nothing against integer occupations or renormalised operator-valued distributions. Smearing over a fixed four-dimensional region also changes the positive-time support requirement near the reflection plane.

## What remains

The low-energy integral can vanish over an interval on continuous spacetime. The missing implication is that the interacting gauge dynamics forces this for every physical preparation with a common endpoint. A continuum construction must also produce the singular local fields with their non-Gaussian correlations. Neither the distribution of rest masses in §2 nor a bound for a pointwise frame supplies those data.

### Sources and scope

- [Jaffe and Witten, *Quantum Yang–Mills Theory*, §§3–4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) state the axiomatic and short-distance requirements.
- [Dütsch and Rehren, *Generalized free fields and the AdS-CFT correspondence*, §§1–2](https://arxiv.org/pdf/math-ph/0209035) describe generalized free fields, positive spectral weights and locality. The discrete measures and the cancellation argument above are given explicitly here.
- [Laine, Vepsäläinen and Vuorinen, *Ultraviolet asymptotics of scalar and pseudoscalar correlators in hot Yang–Mills theory*, §§2 and 5, especially (5.7), (5.9) and (5.17)](https://arxiv.org/pdf/1008.3263) provide the perturbative scalar-channel comparison. Only the leading vacuum term is relevant here. The four-point contraction above is a direct tree-level calculation.
