# A wave that can move freely at every point

Can the geometry impose a minimum energy even if there is a way to avoid the spring at every point? We will solve a continuous wave equation for which the answer is yes. The calculation also tells us which property a fluctuating background would need to supply.

## From the rapid wave to a local response

In Section 7.2, averaging an alternating wave gave a squared response frequency \(4ge\), where \(g\) measures the interaction and \(e\) is a prescribed energy density. Here we allow the direction and strength of the response to vary across space. We take that extension as a model premise. The displacement \(u\) has a finite number of real components in a fixed physical frame. It can describe two polarisations. The coordinates of space and time run continuously. Put

\[
 \partial_t^2u+Ku=0,\qquad K=-c^2\nabla^2+W(x),\qquad 0\le W(x)\le M I.
\]

The last two inequalities compare quadratic forms. The real symmetric matrix \(W\) is measurable and time independent, and its eigenvalues have units of inverse time squared. The quadratic form on \(H^1(\mathbb R^3)\) is \(q[u]=c^2\int|\nabla u|^2+\int u^*W u\). It defines a nonnegative self-adjoint operator. The speed \(c>0\) controls the cost of changing shape.

**A precise averaging statement.** A rapid response \(2\cos^2(\Omega t) W(x)\) converges in the following sense to this effective equation. Use the same finite-energy initial data for both solutions. The two displacements differ in \(L^2\) norm by \(O_T(\Omega^{-1})\) for \(0\le t\le T\) with \(T\) fixed. To prove it, write \(S(t)=\sin(t\sqrt K)/\sqrt K\), extended at zero. The difference is

\[
 -\int_0^t S(t-s)\cos(2\Omega s)W u_\Omega(s)\,ds .
\]

The bounds \(\|S(t)\|\le t\), \(\|S'(t)\|\le1\) and the integral equation first give uniform bounds for \(\|u_\Omega\|\) and \(\|\partial_t u_\Omega\|\) on this interval by Grönwall and differentiation. Integrate the cosine by parts. Both boundary terms vanish and the derivative of the remaining integrand is bounded by \(M(\|u_\Omega\|+T\|\partial_t u_\Omega\|)\). Smooth approximation gives the result for form data and square integrable initial velocities. This controls ordinary fixed-time observations. It gives no infinite-time stability theorem for a drive at finite frequency. The spectral proof below concerns the limiting time-independent system.

## Exactly when a bounded response has a floor

**The criterion.** The bottom of the spectrum of \(K\) is strictly positive if and only if there are a finite side length \(L>0\) and \(\mu>0\) such that every axis-aligned cube \(Q\) of side \(L\) satisfies

\[
 \frac{1}{|Q|}\int_Q W(x)\,dx \ \ge\ \mu I .
\]

This averages the matrix in a common physical frame before testing a direction. The weakest local eigenvalue can vanish everywhere. It suffices for the forward bound to test one tiling. A tiling here partitions an integral in the proof. It neither discretises the wave nor sets a smallest length of space.

**Proof of sufficiency.** Write \(a_Q\) for the mean of \(u\) on \(Q\), \(F_Q=\int_Q|u-a_Q|^2\), \(V_Q=\int_Q u^*Wu\), and \(G_Q=\int_Q|\nabla u|^2\). The constant term and the fluctuation are orthogonal. Applying the average bound to the constant and writing it as \(u-(u-a_Q)\) gives

\[
 \mu |Q||a_Q|^2 \le 2 V_Q+2M F_Q .
\]

For a cube, \(F_Q\le L^2 G_Q/\pi^2\) by expansion in the Neumann cosine basis. The constant mode has been removed, so the first possible squared wave number is \(\pi^2/L^2\). This applies to the restriction of any form-domain wave, without imposing a boundary condition on it. Add the constant and fluctuating terms and sum over cubes. Then \(q[u]\ge d\|u\|^2\) with

\[
 \boxed{d=\min\left\{\frac{\pi^2 c^2}{(1+2M/\mu)L^2},\ \frac{\mu}{2}\right\}>0 .}
\]

For one component, if a fraction at least \(\theta>0\) of each cube has \(W\ge w>0\), replace \(W\) by the smaller binary response \(w\mathbf1_{\{W\ge w\}}\). This gives \(M=w,\ \mu=\theta w\). The Lean file proves the indicated patch inequalities and summation steps under the hypotheses described in its scope note.

**Proof of necessity.** If the criterion fails, for each integer \(j\) choose a cube of side \(j\) in fixed units and a unit vector \(v_j\) in which the average is below \(1/j\) in fixed frequency-squared units. Take a smooth unit-norm bump \(\chi\) in the unit cube. Use \(u_j(x)=j^{-3/2}\chi((x-x_j)/j)v_j\) in the chosen cube with corner \(x_j\). Its energy form is bounded by

\[
 c^2 j^{-2}\|\nabla\chi\|^2+\|\chi\|_\infty^2/j\ \longrightarrow\ 0 .
\]

The squared norm stays one. This proves necessity. It also explains how a large average over the entire universe can conceal arbitrarily soft states.

**A test of chance fluctuations.** Suppose a static scalar response takes the value zero or \(w\) on independent unit cubes, with both probabilities strictly positive. For each fixed integer \(j\), the chance of a completely empty \(j^3\) block is \(p^{j^3}>0\), where \(p\) is the zero probability. Test infinitely many disjoint blocks. The probability none is empty is zero. Intersect the probability-one conclusions over all integers \(j\). Almost surely the spectral bottom is zero, despite a positive mean response. This example tests a frozen random medium. A time-dependent quantum vacuum requires its own estimate.

## Solve one geometry exactly

Let the two physical components share a restoring direction \(n(x)=(\cos(ax_1),\sin(ax_1))\). Choose \(W=w\,nn^T\) for \(w>0\). Here \(a\) measures the turn per unit distance. Where the displacement is perpendicular to \(n\) the local energy cost vanishes. The wave can either keep a fixed direction and pay some restoring energy, or turn and pay some gradient energy. It may also choose a compromise.

Take \(a>0\). In every cube of side \(\pi/a\) the matrix averages to \(wI/2\). Thus \(d=\min(c^2a^2/5,w/4)\) is already enough. For the exact answer write \(u=R(ax_1)v\), with \(R\) the ordinary planar rotation and \(J=R'(0)\). In these coordinates the derivative is \(\partial_1+aJ\), and the response is \(\operatorname{diag}(w,0)\). Fourier transformation gives the Hermitian matrix

\[
 c^2(|k|^2+a^2)I-2ic^2ak_1J+\operatorname{diag}(w,0).
\]

The two squared frequencies are

\[
 \lambda_\pm(k)=c^2(|k|^2+a^2)+w/2
 \ \pm\sqrt{w^2/4+4c^4a^2 k_1^2}.
\]

The bottom lies in the lower branch at \(k_2=k_3=0\). Minimise with respect to \(k_1^2\ge0\). Writing \(B=c^2a^2\), the interior solution has \(c^2 k_1^2=B-w^2/(16B)\). Otherwise the minimum occurs at zero. Thus

\[
 \lambda_*=\begin{cases}
 w/2-w^2/(16B) & 0<w<4B,\\ 
 B & w\ge4B .
 \end{cases}
\]

For \(a=0\) or \(w=0\) the bottom is zero. For the sample \(c=a=\hbar=1,\ w=2\), the coarse estimate gives \(\lambda_*\ge1/5\). The exact result is \(3/4\). The minimum occurs at two **nonzero** wave numbers. A search restricted to spatially uniform modes would miss it.

## Perform the proposed integral

Quantise the normal modes as bosons. Put the vacuum at zero and use the energy sum of all occupied modes, \(H=d\Gamma(\hbar\sqrt K)\). The integrated one-particle state count per unit volume at energy \(E\) is a useful illustration. For each longitudinal wave number \(p\), the allowed transverse momenta form a disk. Its area gives

\[
 \mathcal N(E)=\frac{1}{8\pi^2 c^2}\sum_{\pm}\int_{\mathbb R}
 \left[(E/\hbar)^2-\lambda_\pm(p,0,0)\right]_+dp .
\]

Here \([x]_+=\max(x,0)\). The integral is exactly zero up to \(E=\hbar\sqrt{\lambda_*}\), then positive for every larger \(E\) by continuity of the lower branch. At the edge itself the minimising set has zero volume. This is a density of states, not a probability assigned to a particular preparation.

For the **complete excitation spectrum**, every occupied quantum costs at least \(\hbar\sqrt{\lambda_*}\). Any normalised state perpendicular to the vacuum has at least one quantum in each of its number components. Integrating the energy sums, or applying the spectral projection separately in each sector, gives

\[
 P_H((0,\hbar\sqrt{\lambda_*}))=0,\qquad
 \inf\sigma(H|_{\Omega^\perp})=\hbar\sqrt{\lambda_*}.
\]

One-quantum packets near a minimum prove sharpness. The infimum need not be an energy eigenvalue. A classical wave of arbitrarily small amplitude would have arbitrarily small energy even here. Quantisation is the additional step.

## How the same drawing can mislead us

Suppose the rotation only reflects a local choice of axes. Take instead the covariant derivative \(D_1=\partial_1-aJ\) in the original coordinates. Then \(D_1(Rv)=R\partial_1 v\). The same \(W\) and the same visual pattern now become a constant matrix with one free component and an ordinary derivative. The spectral bottom is zero. Only a turn **relative to physical parallel transport** costs energy. A change in the labels of colour cannot create a mass.

This wave model has a prescribed medium and quadratic dynamics. Its gap is a theorem for that Hamiltonian. Deriving a comparable energy cost from the interacting gauge vacuum is a separate question. For related mathematical background see [Maz’ya and Shubin on positive Schrödinger operators](https://annals.math.princeton.edu/2005/162-2/p07) and [Dall’Ara on matrix potentials](https://arxiv.org/abs/1402.3177). The elementary bounded-coefficient criterion and constants used here follow from the proofs above.
