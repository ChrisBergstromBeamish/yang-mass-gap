# Can overlap select a standing wave in continuous space?

**Result.** In the model below, every constituent has dispersion \(c|p|\). Two exactly coincident profiles pay zero mismatch. Nevertheless the complete Hamiltonian has a positive gap, and in one example a bound state at its lowest rest energy mixes every vertex count from two upwards. The ingredients are quantum localisation, a specified overlap energy and the rule that every vertex belongs to a closed circuit. No spatial grid, bare mass, minimum wavelength or confining potential growing at infinity enters the calculation.

## What one unit of action settles

The Section 1.6 companion *Granularity* (G17–G23) gives \(Q=\sum |b_j|^2=\hbar\) for the least admitted complete packet under its phase rule and calibration. It permits arbitrarily small shares in individual harmonics. For a massless wave on \(\mathbb R^3\) take \(b_L(k)=\sqrt{\hbar}\,L^{3/2}f(Lk)\), with \(f\) even, unit normalised and supported in \(1<|k|<2\). Opposite momenta balance and \(Q=\hbar\), yet \(E=\int c|k||b_L(k)|^2\,dk\le 2\hbar c/L\). If exact periodic standing modes are required, equal opposite waves in a periodic box of side \(L\) give \(2\pi\hbar c/L\). Neither test supplies a common frequency.

More generally, if a unitary dilation preserves the vacuum and scales its subtracted energy form by \(1/L\), dilating any finite-energy unit excitation disproves a positive gap. This observation requires the exact scaling law. It gives no reason to impose that law on a renormalised gauge theory.

## A continuous model with a physical length

Choose a length \(R>0\) and stiffness \(J>0\) independently. The normalised profiles

\[
 f_x(y)=\left(4/(\pi R^2)\right)^{3/4} e^{-2|y-x|^2/R^2}
\]

have overlap \(h_{ij}=\langle f_{x_i},f_{x_j}\rangle=e^{-|x_i-x_j|^2/R^2}\) by completing the square. Assign a directed bond the energy \(J\|f_{x_i}-f_{x_j}\|^2/2=J(1-h_{ij})\). The energy saturates at \(J\) upon separation. It favours binding.

The Hilbert space comprises a separate vacuum and, for each \(n\ge2\), one \(L^2((\mathbb R^3)^n)\) per permutation \(\pi\) of the labels with no fixed points. The arrows \(i\to\pi(i)\) form any collection of disjoint cycles. Labels distinguish vertices. The count \(n\) is a configuration variable, independent of the packet action rule. Specify zero energy and no couplings on the vacuum. Put \(p_i=-i\hbar\nabla_i\) and take the diagonal energy

\[
 A_{n,\pi}=\sum_i\big[c|p_i|+J(1-h_{i,\pi(i)})\big].
\]

For the interaction choose \(g,b\ge0\).

* **Insertion and removal.** Subdivide the arrow leaving \(i\) with a new last label \(n+1\), at position \(z\). Multiply the old wave function by \(f_{x_i}(z)\). This defines an isometry \(S_{n,i}\) since deleting that label recovers the old cycle and \(\|f_{x_i}\|=1\). Couple successive sectors by \(B_n=-g\sum_i S_{n,i}\) and its adjoint. In particular \(\|B_n\|\le gn\).
* **Splitting and joining.** Swap the destinations of two arrows leaving \(i,j\) whenever the new permutation has no fixed point. At each configuration use the symmetric matrix entry \(-b h_{ij}/(1+H_i+H_j)\), where \(H_i=\sum_{k\ne i}h_{ik}\). The sum of the absolute entries for pairs involving a particular vertex is at most \(b\). Each pair is counted twice, so the absolute row sum is at most \(bn/2\).

## The lower bound

Write \(E_*=\hbar c/R\), \(d=\tfrac23\min(4E_*,J)\) and \(\lambda=2g+b/2\). **If \(\lambda<d\), then the vacuum is unique and**

\[
 \Delta\ \ge\ 2(d-\lambda)>0 .
\]

The key is a one-coordinate inequality. With \(D=-i\nabla\), for any fixed centre \(y\) and \(a>0\),

\[
 |D|\ \ge\ \frac{2a}{a^2+|x-y|^2}
\]

as quadratic forms on \(\mathbb R^3\). To see it, extend \(u\) by \(\widehat U(k,t)=e^{-t|k|}\widehat u(k)\) for \(t>0\). Plancherel gives \(\int|\nabla_{x,t}U|^2=\langle u,|D|u\rangle\). The positive function \(F=((t+a)^2+|x-y|^2)^{-1}\) is harmonic in this half space. Expanding and integrating by parts gives

\[
 \int|\nabla U|^2=\int F^2|\nabla(U/F)|^2+
 \int_{\mathbb R^3}\frac{2a}{a^2+|x-y|^2}|u|^2\,dx .
\]

First take smooth compactly supported Fourier data away from zero, allowing cutoffs at infinity to be removed by decay. Such data are dense in the \(H^{1/2}\) form norm. The extension coordinate is only a proof device.

Fix every position except \(x_i\), take \(y=x_{\pi(i)}\) and \(a=R/2\). This uses the exclusion of singletons. With \(s=|x_i-y|^2/R^2\), each summand of \(A\) dominates

\[
 \frac{4E_*}{1+4s}+\frac{Js}{1+s}\ \ge\ d,\qquad
 \frac1{1+4s}+\frac{s}{1+s}-\frac23
 =\frac{(1-2s)^2}{3(1+s)(1+4s)} .
\]

Here \(e^s\ge1+s\). The bound holds after integrating all remaining positions. The separate summands need never commute.

Let \(N[\psi]=\sum n\|\psi_n\|^2\). Insertion and removal together cost at worst \(2gN[\psi]\), since \(2gn\|\psi_n\|\|\psi_{n+1}\|\le gn(\|\psi_n\|^2+\|\psi_{n+1}\|^2)\). The row bound costs at most \(bN[\psi]/2\) by the same inequality. Thus \(|(H-A)[\psi]|\le\lambda N[\psi]\le(\lambda/d)A[\psi]\). Each sector of \(A\) has bounded potential and a closed kinetic form. Their direct sum is closed. The full form has equivalent form norm, so defines a self-adjoint generator of continuous time evolution. Finite smooth sector sums form a core. Since \(N\ge2\) off the vacuum, the claimed bound follows. A smooth two-vertex trial gives finiteness. The lower estimate also allows arbitrary phases preserving the stated norms and Hermitian symmetry.

## Is there an actual bound standing wave?

Set \(J=4E_*\), \(g=b=E_*/20\) and use the displayed negative real couplings. **The gap equals the lowest internal eigenvalue at total momentum zero**, with

\[
 \frac{61}{12}\ \le\ \frac{\Delta}{E_*}\ \le\ 
 \frac8{\sqrt\pi}+8\left[1-(4/5)^{3/2}\right]
 \simeq 6.78918 .
\]

Use \(x_1\) and the relative positions \(x_i-x_1\), then Fourier transform \(x_1\). At total momentum \(P\) the first momentum becomes \(P-\sum_{i>1}p_i\). All couplings are independent of \(P\). The fiber forms change by at most \(c|P-P'|\) per unit norm, so the preceding bounds hold for every \(P\) by continuity.

Replacing all components by their moduli and setting \(P=0\) can only decrease energy. For the kinetic terms use the identity

\[
 \int_{\mathbb R^3}|e^{ik\cdot z}-1|^2\,\frac{dz}{|z|^4}=C|k|,\qquad 0<C<\infty ,
\]

by rotation and scaling. Plancherel expresses the kinetic form through squared translation differences. For the first term the translation shifts all relative positions together with an extra phase \(e^{iP\cdot z/\hbar}\). Taking absolute values removes that phase by the reverse triangle inequality. The negative couplings have nonnegative kernels after removing the minus sign. Consequently the rest infimum is lowest, and normalised packets supported near \(P=0\) approach it by the continuity estimate.

In the rest fiber take just the two-vertex component \(u(r)=(\pi w^2)^{-3/4}e^{-|r|^2/(2w^2)}\), \(w=R/2\). Its kinetic mean is \(4\hbar c/(\sqrt\pi w)\), and the mean overlap is \((1+w^2/R^2)^{-3/2}\). This proves the upper bound.

To see why the infimum is attained internally, split any rest vector into its two-vertex part \(u\) and all remaining parts \(v\). The cross term costs at most \(2g(\|u\|^2+\|v\|^2)\). Dropping the two-vertex kinetic term gives

\[
 H(0)[u,v]\ \ge\ 
 \left[\min(2J,3(d-\lambda))-2g\right]\|(u,v)\|^2
 -2J\int e^{-|r|^2/R^2}|u(r)|^2\,dr .
\]

The bracket equals \(301E_*/40=7.525E_*\). Below any fixed energy strictly under this bracket the spectral subspace is finite dimensional. Otherwise an orthonormal sequence there would converge weakly to zero with bounded kinetic means by the relative form estimate. The weighted integral tends to zero along such a sequence. Indeed, a bounded Fourier cutoff followed by multiplication by \(e^{-|r|^2/(2R^2)}\) has square-integrable kernel, and the discarded squared norm is bounded by the first momentum moment divided by the cutoff. This contradicts the inequality. The trial energy therefore lies below the essential spectrum and the lowest level is an eigenvalue.

Choose a lowest eigenvector with nonnegative components by taking componentwise moduli, which preserve the minimum. It has \(u\ne0\) by the bound on \(v\). In fact **every count occurs**. If \(\psi_n\ne0\) and \(\psi_{n+1}=0\), testing the eigenvalue equation in the empty sector gives \(B_n\psi_n+B_{n+1}^*\psi_{n+2}=0\). Both terms are nonpositive and the first is nonzero since the insertion profiles are positive. Induction proves the claim. The internal pattern is stationary up to a common phase. Exact total momentum zero still describes a delocalised centre.

## What can be carried into a local relativistic field?

In units \(c=\hbar=1\), use the normalised two-vertex Gaussian trial vector \(\xi\) above. Define the probability measure

\[
 \rho(I)=\langle\xi,\mathbf 1_I(H(0)^2)\xi\rangle
\]

on squared masses. It has no support below \(\Delta^2\) and a **positive atom** there. The nonnegative eigenvector's nonzero two-vertex part has strictly positive overlap with \(\xi\). There is additional weight above the atom since \(B_2\xi\ne0\).

Use this \(\rho\) in the [generalized free field construction](https://arxiv.org/pdf/math-ph/0209035#page=2). Integrating the free scalar commutators over \(\rho\) preserves their vanishing at spacelike separation. The moving energy in each mass shell is now \(\sqrt{|P|^2+s}\) for \(s\) drawn from the spectral measure. One quantum in the atom with arbitrarily small momentum approaches \(\Delta\), and every nonempty sector costs at least \(\Delta\). This local relativistic comparison retains the threshold by changing the moving dynamics. Its higher correlations are Gaussian, so it does not transfer the original interactions to a local gauge field.

## Limits of the inference

The gap comes from the energy of separating overlapping profiles and the kinetic cost of keeping them close. Admitting one uncoupled massless singleton restores the soft-packet counterexample. The model assumes the profile law, scales, allowed cycles, conversion rates and a decoupled vacuum. It gives a continuous translation-invariant many-body Hamiltonian with a preferred time. It supplies no proof of relativistic locality, gauge dynamics, or equivalence to four-dimensional pure Yang–Mills. Transferring the estimate requires deriving comparable control of the **actual vacuum-subtracted form on the entire physical space** from those dynamics.

**References.** [Caffarelli and Silvestre, harmonic extension](https://arxiv.org/abs/math/0608640) gives the general boundary method. [Lampart, Functional Analysis II, Theorem 3.19](https://www.mathematik.uni-muenchen.de/~lampart/FA2_WS19_Lampart_week12.pdf#page=31) covers relatively bounded form perturbations. [Jaffe and Witten, §§3–4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) specify the target problem.
