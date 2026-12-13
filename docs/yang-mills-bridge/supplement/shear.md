# A direct test in the Yang–Mills equations

Do the oscillations of the colour field supply their own spring? We can test the idea on an exact classical solution of pure gauge theory in continuous space and time. The test reveals a distortion we must include. In this channel the full magnetic energy cancels the quadratic restoring term.

## A non-Abelian background

Use SU(2), temporal gauge and \(c=1\). Identify the Lie bracket with the three-dimensional vector product. Absorb the coupling into the connection and suppress the common positive energy prefactor. Let \(e_i\) be fixed colour axes. Write \(A_i=f(t)e_i\) for the three spatial components. With \(D_i=\partial_i+A_i\times\) and \(F_{ij}=\partial_iA_j-\partial_j A_i+A_i\times A_j\), the equations are

\[
 \ddot A_i=\sum_jD_j F_{ji},\qquad \sum_i D_i\dot A_i=0 .
\]

The background satisfies the constraint, and substitution gives \(f''+2f^3=0\). For \(f(0)=A>0,\ f'(0)=0\) the first integral is \((f')^2+f^4=A^4\). The wave has period \(T=4\int_0^A (A^4-u^4)^{-1/2}du\), and \(f(t+T/2)=-f(t)\). All of this works at nonzero field strength. The background has finite positive energy density and infinite total energy on all of space. It is a classical test configuration, not the quantum vacuum.

## The distortion that costs no quadratic magnetic energy

At one instant change the diagonal readings from \((f,f,f)\) to \((f+u,f-u,f)\). The magnetic energy per unit volume is exactly

\[
 \tfrac12[(f^2-u^2)^2+f^2(f-u)^2+f^2(f+u)^2]
 =\tfrac32 f^4+\tfrac12u^4.
\]

One product contributes \(-2f^2u^2\) inside the brackets. Two others contribute \(+f^2u^2\) each. The cancellation holds at every instant, so averaging over the oscillation cannot restore that term. The matrix \(B_i\cdot B_j\) of magnetic inner products changes at linear order by \(-2 f^3 u\,\operatorname{diag}(1,-1,0)\). A gauge transformation would leave this matrix unchanged. This is a physical linear distortion.

The linear equation at zero wave number is \(u''=0\). The restricted two-variable ansatz does not solve the general nonlinear evolution because other components respond at order \(u^2\). A quartic potential can still produce a quantum level spacing. This test concerns linear response.

## Check all wavelengths near zero

A perfectly uniform perturbation is not a normalisable wave packet on infinite space. To test genuine long waves, let \(v_\sigma=e_1+i\sigma e_2\), \(\sigma=\pm1\), and use the real or imaginary part of

\[
 a_i(t,x)=y(t)e^{ikx_3}(v_\sigma)_i v_\sigma .
\]

Here the first index is spatial and the last vector is in colour space. This perturbation is symmetric, traceless and transverse. In particular \(\sum_i D_i a_i=0\) and the linear Gauss constraint holds because the contraction of the symmetric tensor with the antisymmetric bracket vanishes. The linearised equation in this sector is

\[
 \ddot a_i=\sum_j(D_jD_j a_i-2 F_{ji}\times a_j).
\]

The first term gives \((-k^2+2\sigma kf-2f^2)a_i\) since \(e_3\times v_\sigma=-i\sigma v_\sigma\). The second gives \(+2f^2a_i\) by the vector triple product and tracelessness. Hence

\[
 y''+(k^2-2\sigma k f(t))y=0 .
\]

This equation also appears in [Pasechnik, Prokhorov and Vereshkov, the tensor-mode equations following (4.24)](https://arxiv.org/pdf/1307.5695#page=21). We can decide the small-\(k\) issue without a sinusoidal approximation for \(f\).

## A controlled long-wave calculation

Let \(D(k)\) be the trace of the map carrying \((y,y')\) through one period. Its determinant is one by conservation of the Wronskian. Let \(F\) here denote the periodic mean-zero primitive of \(f\), and write \(\langle h\rangle=T^{-1}\int_0^T h(t)dt\).

**Claim.** For fixed nonzero amplitude,

\[
 D(k)=2-T^2 k^2(1+4\langle F^2\rangle)+O(k^4).
\]

Indeed, set \(q=k^2-2\sigma k f(t)\). Iterate the integral equation
\(y(t)=y(0)+t y'(0)-\int_0^t(t-s)q(s)y(s)ds\) for the two unit initial vectors. The series is analytic near \(k=0\) by uniform convergence on compacts, using the factorial from each ordered integration simplex. The first two corrections to the trace are

\[
 -T\int_0^T q(t)dt
 +\int_{0<s<t<T}(t-s)(T-t+s)q(s)q(t)\,ds\,dt .
\]

The linear integral is \(-T^2k^2\). Extend \(K(x)=x(T-x)\) from \([0,T]\) periodically. Then \(K''=2T\delta_0-2\) on the circle. Symmetrise the ordered integral and integrate twice by parts. The contribution with two factors of \(f\), before multiplication by \(4k^2\), is

\[
 \tfrac12 \int_0^T\!\int_0^T K(t-s) F'(t)F'(s)\,dt\,ds
 =-T\int_0^T F(t)^2 dt .
\]

Changing \(k\) to \(-k\) shifts the coefficient by half a period. Period maps with different starting times are conjugate, so the trace is even. This removes the cubic remainder and proves the claim.

For sufficiently small nonzero \(k\), the trace lies strictly between \(-2\) and \(2\). The two multipliers are phases. Choose the frequency branch near zero by \(D(k)=2\cos(T\omega_F)\). Then

\[
 \boxed{\omega_F=|k|\sqrt{1+4\langle F^2\rangle}+O(|k|^3).}
\]

The branch approaches zero continuously. Spatial rotation of the construction rotates the colour frame with it. Superposing a small cone of wave vectors bounded away from zero gives square-integrable linear disturbances with arbitrarily small positive principal frequencies. A plane wave at a single exceptional point was never needed.

### An independent check of the coefficient

Choose \(F(0)=0\). The equation implies \(f^2-i f'=A^2 e^{2iF}\), and symmetry gives mean zero for this primitive. On the first quarter-period put \(\theta=2F\), so \(dt=d\theta/(2A\sqrt{\cos\theta})\). If \(M_\nu\) is the weighted mean of \(\theta^2\) on \([0,\pi/2]\) with weight \(\cos^{\nu-1}\theta\), then \(4\langle F^2\rangle=M_{1/2}\). Integrating the second derivative of \(\cos^{\nu+1}\theta\) against \(1\) and \(\theta^2\) gives \(M_\nu=M_{\nu+2}+2/(\nu+1)^2\) for \(\nu>0\). Since the weights concentrate at zero, iteration gives

\[
 1+4\langle F^2\rangle=1+8\sum_{j\ge0}(4j+3)^{-2}\simeq2.270939824 .
\]

For \(A=1\) and \(k=0.01\) direct integration gives \(\omega_F\simeq0.015072\). The quantity is a Floquet frequency, measured modulo \(2\pi/T\) in a time-periodic medium. The coefficient is neither a causal signal speed nor the energy of an excitation of the quantum vacuum. The accompanying Python calculation checks the exact cancellation and the small-wave-number prediction numerically.

## Consequence for the proposed proof

This rules out a particular shortcut. A nonzero oscillating SU(2) background does not automatically give every physical polarisation a positive minimum linear-response frequency. The same test is available in an embedded \(\mathrm{su}(2)\) subalgebra of a compact simple Lie algebra, since brackets within it stay there. One counterexample in SU(2) already suffices to reject the automatic inference.

A viable quantum proof can still use fluctuations. It must estimate the energy **after** the vacuum has adjusted, including the shear, or equivalently show loss of memory for every surviving centred physical preparation. The following two regulated calculations take these two approaches. Neither assumes a mass for the gauge field.
