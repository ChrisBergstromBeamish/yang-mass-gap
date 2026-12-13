# What does the wave comparison itself enforce?

Keep one real wave \(X(x,t)\) on continuous space and time. We can test its own dynamics before introducing constituents of any kind. Two questions give different answers. Instantaneous data can carry a fixed unit of free wave action at arbitrarily low energy. Requiring an exactly repeating, spatially localised solution of the full smooth scalar law excludes every nonzero candidate under the conditions below.

## Which law is being tested?

The dark matter companion *Can a wave supply its own restoring force?* and Section 7.2 charge for changes in \(X\) and in its square. For smooth profiles a spatial difference quotient tends to a derivative. Take the corresponding continuous scalar law, with \(c>0,\ g\ge0\), unit inertia density and \(\Pi=\partial_t X\).

\[
 E=\frac12\int_{\mathbb R^3}
 \left[\Pi^2+c^2|\nabla X|^2+gc^2|\nabla(X^2)|^2\right]\,dx .
\]

The action uses the same integrand with both spatial signs reversed. This is a choice of dynamics inherited from the scalar comparison. It is the smooth version of the law. The rapidly alternating background in Section 7.2 does not have that smooth limit.

## Can this law sustain a localised standing wave?

**No, for an exactly periodic smooth solution with the following decay.** Assume that over one period the energy is integrable and \(X,X^2\) are square integrable in space and time. Let \(T,U,V\) be the integrals over the period of the three respective positive energy terms, including their coefficients. A solution is stationary for periodic variations of \(T-U-V\).

First vary the amplitude to \(aX\). Then vary the spatial argument to \(X(\lambda x,t)\), keeping the period fixed. The two actions become

\[
 a^2(T-U)-a^4V,\qquad
 \lambda^{-3}T-\lambda^{-1}(U+V).
\]

Differentiating at one gives \(T=U+2V\) and \(3T=U+V\). Thus \(2U+5V=0\). The spatial gradient vanishes, and square integrability forces the constant to be zero.

For the boundary justification, truncate the amplitude variation to \(\chi_R X\), where \(\chi_R=1\) inside radius \(R\), zero beyond \(2R\), with \(|\nabla\chi_R|\le C/R\). The extra integrals involve \(X\nabla X\) and \(X^2\nabla(X^2)\) times \(\nabla\chi_R\), and vanish by Cauchy–Schwarz. For the spatial variation use the vector field \(\chi_R x\). Changing variables in the action differentiates only the Jacobian and spatial derivative matrices. The terms containing \(x\nabla\chi_R\) are bounded by a constant times the energy in the annulus, which vanishes in the limit. Time boundary terms cancel by periodicity.

## How much can a finite comparison certify?

Use the free-mode action coordinates of *Granularity*, applied at one instant. With \(D=-i\nabla\), \(\omega=c|D|\) and unitary Fourier convention, put

\[
 b=(\omega^{1/2}X+i\omega^{-1/2}\Pi)/\sqrt2,\qquad Q=\|b\|_2^2.
\]

Assume finite \(Q\). These are the classical displacement and velocity quadratures. The operator \(|D|\) multiplies Fourier coefficients by \(|k|\). The coefficient \(b(x)\) depends on data at other positions. No local particle momentum or probability interpretation has been assumed. For real data the quadratic part of \(E\) is \(c\int |k||\widehat b(k)|^2\,dk\).

Compare each profile to itself displaced by distance \(r\). Average the real inner product over all directions with unit total weight. Denote this overlap by \(A(r)\) for \(b\) and \(C(r)\) for \(X^2\). Then \(A(0)=Q\) and

\[
 E=\frac{4c}{\pi}\int_0^\infty\frac{Q-A(r)}{r^2}\,dr
 +3gc^2\lim_{r\downarrow0}\frac{C(0)-C(r)}{r^2}.
\]

For \(g=0\) omit the last term. **At every fixed distance \(R>0\) this implies the direct comparison**

\[
 E\ \ge\ \frac{2c}{R}[Q-A(R)]
      +\frac{3gc^2}{R^2}[C(0)-C(R)] .
\]

To prove both formulas, Plancherel turns a profile's overlap loss into the integral of its Fourier power times \(L(r|k|)\), where \(L(t)=\int_0^1(1-\cos(tu))\,du\). Since \(1-\cos z\le\min(|z|,z^2/2)\), we have \(L(t)\le\min(t/2,t^2/6)\) for \(t\ge0\), and \(L(t)/t^2\to1/6\). This proves the bound and the small-distance limit by domination. Also \(\int_0^\infty L(t)t^{-2}\,dt=\pi/4\). Indeed \(t^{-2}=\int_0^\infty v e^{-vt}\,dv\) reduces the inner integral for \(1-\cos(tu)\) to \(\int_0^\infty u^2/(v^2+u^2)\,dv=\pi u/2\). Nonnegativity permits each exchange.

Thus a selection rule requiring \(Q\ge\hbar\) and \(A(R)\le(1-\eta)Q\) at common \(R\) and \(\eta>0\) would give \(E\ge2c\eta\hbar/R\). A common loss of squared-reading overlap would also give a bound when \(g>0\). The contrast must be established independently.

## Why the action unit cannot enforce the contrast

Choose smooth rapidly decreasing nonzero data with \(Q=\hbar\), even taking \(\Pi=0\). For a dimensionless scale factor \(L\) use

\[
 X_L(x)=L^{-1}X(x/L),\qquad \Pi_L(x)=L^{-2}\Pi(x/L).
\]

Then \(b_L(x)=L^{-3/2}b(x/L)\). The whole action is unchanged, while the quadratic energy scales as \(L^{-1}\) and the squared-reading energy as \(L^{-3}\). Both vanish in the limit. Free-mode action need not be conserved by the nonlinear equation, so this test concerns instantaneous admission. The periodic-solution argument above treats the separate dynamical requirement.

The overlap identity and the two variations are deductions for this smooth scalar law. No assumption about a particle count, conversion or binding enters them. Neither a classical energy infimum nor absence of classical periodic solutions determines the spectrum above an interacting quantum vacuum. Pure gauge curvature dynamics would require its own argument.
