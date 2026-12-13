# How much can two interior time slices remember?

Consider the Wilson regulator for pure gauge theory. Use the grid only to do the integrations at finite resolution. The question about continuous spacetime concerns the limit as that resolution is removed.

A finite interval in Euclidean time gives a sufficient variance test for a physical spectral gap, with no input value for the vacuum wavefunction or gap. For SU(2) the test gives a volume-independent estimate over a larger interval than the elementary path count in Section 7.6. A configuration of two winding loops defeats even the averaged version of the test in a particular weak-coupling limit. The simultaneous limit needed for the original problem stays open.

## 1. A conditional integral with no unknown vacuum

Take a periodic spatial cube with \(L\ge3\) sites per side. Write \(dX\) for product probability Haar measure on the independently oriented spatial links. Take \(\beta>0\). Use \(s(U)=\operatorname{Re}\operatorname{tr}R(U)/\dim R\) for a faithful unitary representation. Set \(S(X)=\sum_p s(X_p)\) over spatial plaquettes, each counted once. In temporal gauge the one-step symmetric kernel is

\[
 T(X,Y)=\exp\left\{\beta\left[
 \tfrac12 S(X)+\tfrac12 S(Y)+\sum_e s(X_eY_e^{-1})\right]\right\}.
\]

Let \(b=ma\) with integer \(m\ge1\) and time spacing \(a\). Take either \(K=T^m\) or the physical kernel

\[
 K(X,Y)=\int T^m(X,g\cdot Y)\,dg,
 \qquad (g\cdot Y)_{xy}=g_xY_{xy}g_y^{-1}.
\]

Powers mean composition under Haar integration. Gauge averaging commutes with \(T\) and projects onto singlets. Thus both choices agree on singlets. The unprojected choice tests more functions. Its periodic chain below is an auxiliary trace with fixed temporal gauge, sufficient for bounding the singlet eigenvalues. The projected chain performs the gauge averaging.

These continuous, strictly positive symmetric kernels are compact. They are positive as operators by the character expansion of \(\exp(\beta s)\) with nonnegative coefficients followed by sandwiching with the spatial multipliers. The largest eigenvalue \(\lambda_0\) is simple with a strictly positive normalised eigenfunction \(h\) by positivity improvement. Uniqueness gives gauge invariance of \(h\). The stationary chain has law \(h^2dX\) and transition \(K(X,Y)h(Y)dY/(\lambda_0h(X))\). A physical eigenvalue ratio \(r>0\) corresponds to excitation energy \(-(\hbar/b)\log r\).

Given two end slices \(A,B\) separated by \(3b\), form the probability law

\[
 \nu_{A,B}(dX\,dY)=
 \frac{K(A,X)K(X,Y)K(Y,B)}{K^3(A,B)}\,dX\,dY .
\]

The vacuum factors cancel exactly. Let \(\rho(A,B)\) be the supremum of \(|\operatorname{Corr}(f(X),g(Y))|\) over square-integrable real functions of nonzero variance. With the projected kernel it suffices to use gauge-invariant functions. Averaging over the independent frames preserves the covariance and can only decrease the variances.

For \(C,D\) let

\[
 \eta_{C,D}(dB)=
 \frac{K(C,B)K(B,D)}{K^2(C,D)}\,dB,
 \qquad
 Q=\sup_{A,C,D}\int \frac{\eta_{C,D}(dB)}{1-\rho(A,B)} .
\]

Symmetry allows either end to be resampled. At fixed cutoffs the densities are bounded above and away from zero, so the maximal correlations are uniformly less than one by comparison with a positive multiple of the product of their marginals. The supremum defining each correlation can use a countable dense set of continuous functions.

**Conditional variance theorem.** If \(1<Q<2\), then

\[
 \boxed{\displaystyle
 \Delta_{a,L}\ \ge\ \frac{\hbar}{b}
 \operatorname{arcosh}\!\left(\frac{Q}{2(Q-1)}\right).}
\]

In particular a uniform bound \(\rho\le p<1/2\) gives the argument \(1/(2p)\). An occasional value above \(1/2\) need not defeat the averaged test. The case \(Q=1\) rules out every strictly positive excited transfer ratio.

### Proof by conditional variances

On a time circle of \(N\ge7\) slices use density proportional to \(\prod_i K(X_i,X_{i+1})\). Let \(P_i\) average over slice \(i\) conditional on all the others. Put \(D_i=I-P_i\), an orthogonal projection, and \(M=\sum_i D_i\).

Condition on every variable except \(X_i,X_{i+1}\). The two remaining variables have law \(\nu_{A,B}\) with \(A=X_{i-1}\), \(B=X_{i+2}\). On centred functions the two conditional expectation projections have ranges consisting of functions of one variable each. The inner product of vectors in these ranges has absolute value at most \(\rho\) times their norms' product. Thus the addition map from the direct sum of the ranges has squared norm at most \(1+\rho\). Multiplying that map by its adjoint bounds the sum of the two expectation projections by \(1+\rho\). Consequently \(D_i+D_{i+1}\ge1-\rho\) on this centred space and kills constants. Squaring gives the adjacent-pair bound in quadratic forms

\[
 D_iD_{i+1}+D_{i+1}D_i\ \ge\ 
 -\rho(A,B)(D_i+D_{i+1}).
\]

For \(v=D_iF\), resample \(B\) alone. Its conditional law is \(\eta_{X_{i+1},X_{i+3}}\). Weighted Cauchy–Schwarz gives

\[
 |P_{i+2}v|^2\le Q P_{i+2}[(1-\rho)|v|^2],
 \qquad
 \mathbb E[\rho|v|^2]\le
 (1-Q^{-1})\|v\|^2+Q^{-1}\|D_{i+2}v\|^2 .
\]

For \(D_{i+1}F\) resample \(A\) instead. Nonadjacent projections commute by conditional independence. Each pair at distance two therefore contributes \(2\|D_{i+2}D_iF\|^2\) in \(M^2\), covering both charges of \(Q^{-1}\) above. More distant terms are nonnegative. Summing gives

\[
 M^2\ge(2/Q-1)M,\qquad
 (2/Q-1)\operatorname{Var}F\le\sum_i\|D_iF\|^2 .
\]

The second inequality follows by spectral calculus since the common kernel consists of constants. Indeed the finite-volume density is equivalent to product measure and a function independent of each coordinate separately is constant.

### From the auxiliary inequality to physical time

First let \(N\) tend to infinity on a fixed finite window. Normalised powers of the continuous kernel converge to the vacuum projection by compactness and simplicity, uniformly as kernels after sandwiching with one kernel on either side. All the variance terms for a function of the window are local to it and its two neighbours. This gives the displayed inequality in the stationary chain for bounded functions of finitely many slices.

Take a real centred unit-variance eigenfunction \(f\) of its transition operator with eigenvalue \(0<r<1\). It is bounded by kernel continuity and positivity of \(h\). For \(F_n=\sum_{i=1}^n f(X_i)\) we have

\[
 \frac1n\operatorname{Var}F_n\longrightarrow\frac{1+r}{1-r}.
\]

Indeed the correlations are \(r^{|i-j|}\). Each conditional variance on the right is bounded by the mean square error using the predictor \(r[f(X_{i-1})+f(X_{i+1})]/(1+r^2)\), namely \((1-r^2)/(1+r^2)\). Hence

\[
 2/Q-1\le\frac{(1-r)^2}{1+r^2}
 =1-\operatorname{sech}(bE/\hbar).
\]

This proves the theorem. No sampling dynamics has been identified with physical time.

**Sharpness check.** For the stationary Gaussian chain \(X_{i+1}=rX_i+\sqrt{1-r^2}\,\xi_i\) with independent standard normal noises, the conditional two-slice precision matrix is proportional to the matrix with diagonal \(1+r^2\) and off-diagonal \(-r\). Its correlation is \(r/(1+r^2)\), also its maximal correlation since conditional expectation acts on normalised Hermite polynomials of degree \(k\) by the \(k\)-th power of that correlation. This follows by conditioning the generating function \(e^{tx-t^2/2}\). The formula recovers the exact energy. Independent copies have the same maximal correlation by the tensor product of these bases. Thus this test can stay effective for many coordinates.

## 2. An explicit Wilson bound for SU(2)

Use the fundamental representation, so \(s(U)=\tfrac12\operatorname{tr}U\). Identify SU(2) with unit quaternions on the unit round \(S^3\). Take the unprojected kernel, \(m=1\). Then, uniformly in the spatial volume,

\[
 \boxed{\displaystyle
 0<\beta<3/14\quad\Longrightarrow\quad
 \Delta_{a,L}\ge
 \frac{\hbar}{a}\operatorname{arcosh}
 \left(\frac{3-12\beta}{2\beta}\right).}
\]

Here is a derivation directly from the dynamics.

**One link.** Conditional on the other links the density relative to Haar measure is proportional to \(e^{v\cdot x}\) for some real four-vector \(v\). Multiplication by a fixed unit quaternion and inversion are orthogonal linear maps. Every plaquette is linear in each link separately. For all \(v\) this law satisfies

\[
 3\operatorname{Var}(u)\le\int|\nabla u|^2\,d\mu_v .
\]

To verify it set \(t=|v|\) and use polar angle \(\theta\) from the direction of \(v\). The radial density is proportional to \(w=e^{t\cos\theta}\sin^2\theta\). Put \(D=-w^{-1}\partial_\theta(w\partial_\theta)\). In nonconstant angular harmonics on \(S^2\) the operator is bounded below by \(D+2\csc^2\theta\), since the angular eigenvalues are \(\ell(\ell+1)\). For a nonconstant radial eigenfunction \(u\), differentiation of \(Du=\lambda u\) gives

\[
 (D+2\csc^2\theta+t\cos\theta)u'=\lambda u'.
\]

For \(j=0,1\), set \(k=(1+j)/5\) and \(z=\sin\theta\,e^{-kt\cos\theta}\). Direct differentiation gives

\[
 \frac{(D+2\csc^2\theta+jt\cos\theta)z}{z}
 =3+k(1-k)t^2\sin^2\theta\ge3 .
\]

Indeed the coefficient of \(t\cos\theta\) is \(1+j-5k\). Writing a test as \(zq\) leaves the additional nonnegative integral \(\int wz^2|q'|^2d\theta\) after integration by parts. The relevant smooth angular coefficients and radial derivatives vanish at least linearly at the poles. The boundary terms vanish. The smooth elliptic operator on the compact sphere has a complete eigenbasis, proving the inequality.

**A whole slice.** Freeze its two neighbours. Write \(V\) for the log density of this slice relative to product Haar measure and \(L_i=\Delta_i+\nabla_i V\cdot\nabla_i\) for the link generators. The preceding bound, applied conditionally by spectral calculus, gives \(\int(L_i u)^2\ge3\int|\nabla_i u|^2\). All integrals in this step use the conditional slice measure. Integration by parts twice for \(i\ne j\) gives

\[
 \int L_i u\,L_j u=
 \int\left(\|\nabla_i\nabla_j u\|^2-
 \nabla_i\nabla_j V(\nabla_i u,\nabla_j u)\right).
\]

Each shared spatial plaquette contributes at most \(\beta\) to the mixed operator norm by multiplicativity of quaternion norms. Temporal terms here are linear one-link fields. Each spatial link belongs to four spatial plaquettes with three partners apiece. Summing the ordered mixed terms and using \(2xy\le x^2+y^2\) gives

\[
 \int\left(\sum_i L_i u\right)^2
 \ge (3-12\beta)\int|\nabla u|^2 .
\]

Thus the conditional slice has Poincaré gap at least \(\kappa=3-12\beta\) when positive, again by the compact elliptic spectral theorem.

**Two adjacent slices.** Their only mixed term in the log density is \(\beta\sum_e X_e\cdot Y_e\), with mixed operator norm at most \(\beta\). For a unit tangent vector \(v\) at \(X\), differentiation gives

\[
 \partial_v\mathbb E[g(Y)\mid X]
 =\operatorname{Cov}\big(g(Y),\partial_v\log\nu_{A,B}(X,Y)\mid X\big),
\]

where the log refers to the density. The two conditional Poincaré bounds on the functions inside this covariance give

\[
 |\nabla_X\mathbb E[g\mid X]|^2
 \le(\beta/\kappa)^2\mathbb E[|\nabla_Y g|^2\mid X].
\]

Use the bound in both directions on a pair of centred unit singular functions with \(\mathbb E[g\mid X]=\rho f\) and \(\mathbb E[f\mid Y]=\rho g\). They exist and are smooth for \(\rho>0\) by compactness and smoothing of the conditional kernels. Integrate, multiply the two inequalities and cancel the nonzero gradient norms. This gives \(\rho\le\beta/\kappa\), proving the claimed estimate. For example \(\beta=0.1\) gives \(\Delta_{a,L}\ge(\hbar/a)\operatorname{arcosh}9\), even though \(18\tanh(0.1)>1\) in the path bound.

## 3. A physical obstruction to the averaged estimate

Could projection onto singlets make the same argument work at arbitrarily large \(\beta\)? Fix \(L,m\) and now use the **projected** SU(2) kernel. Take the initial slice \(A\) to have all links equal to identity. Choose a flat final slice \(B_*\) with holonomies \(-I,-I,I\) around the three periodic spatial directions. It can be realised with a single sheet of negative central links across each of the first two seams. The two endpoint orbits are distinct.

Unfold the three kernels into \(n=3m\) temporal-gauge steps. The initial links can be fixed to \(A\) and the final ones are \(g\cdot B_*\) integrated over \(g\). This follows by commuting the frame projections through the transfers for invariant interior tests. Subtract the constant maximal plaquette action so each plaquette costs \(1-s(U_p)\), with the usual half spatial weights at the endpoints.

On each straight periodic line in direction 1 or 2 the holonomy goes from \(I\) to \(-I\). Its distance on the unit \(S^3\) is \(\pi\). By bi-invariance and the triangle inequality the sum of the \(nL\) temporal link angles along this line is at least \(\pi\). Their total cost is at least

\[
 nL[1-\cos(\pi/(nL))].
\]

Indeed this number is less than one since \(nL\ge9\). Any angle at least \(\pi/2\) costs at least one. Otherwise strict convexity on the relevant interval proves the bound and forces all angles equal at equality.

Sum over the disjoint lists of temporal plaquettes on all lines of the first two directions. The lower bound is attained together with zero spatial cost and zero third-direction temporal cost. At step \(j\) use constant links \(\exp(\epsilon_d u\pi j/(nL))\) for \(d=1,2\), with either sign \(\epsilon_d=\pm1\) and an imaginary unit quaternion \(u\), and identity for \(d=3\). The endpoint has the prescribed orbit, as can be seen by transporting frames to move all holonomies to the seams.

At **every** minimiser the successive holonomies along each line follow a shortest geodesic from \(I\) to \(-I\), advancing by \(\pi/n\) per step, since both triangle inequalities must be equalities. A shortest broken geodesic has no interior corner. At one base point take the two holonomies \(W_1,W_2\). Spatial flatness makes them commute. Thus at \(j=m,2m\) their axes are fixed along the geodesics and parallel or antiparallel. Consequently

\[
 Z=\tfrac12\operatorname{tr}(W_1W_2)
\]

has the same value on both interior slices, either \(1\) or \(-1/2\). Spatial reflection through this base point reversing the first winding fixes the boundary orbits and exchanges these values. This is a physical distinction between configurations.

Set \(f=\mathbf1_{\{Z>1/4\}}\). The closure of the event \(f(X)\ne f(Y)\) misses the compact set of minimisers, so the action on it exceeds the minimum by a positive amount. A neighbourhood of a minimiser has positive measure and action excess less than half this amount. The mismatch probability is therefore at most \(C e^{-c\beta}\). Reflection and concentration give probabilities tending to \(1/2\) for each value of \(f\). All constants here may depend on \(L,m\).

This obstruction persists in the **averaged** test. For \(B\) within \(1/\beta\) of \(B_*\) in the maximum link metric, the unnormalised bridge densities change by bounded factors independent of \(\beta\), by smoothness of the finite action before endpoint frame integration. The two binary variances stay bounded below and the mismatch estimate persists. Since
\(\operatorname{Var}(f(X)-f(Y))\ge 2\sqrt{\operatorname{Var} f(X)\operatorname{Var} f(Y)}(1-\operatorname{Corr}(f(X),f(Y)))\), we obtain

\[
 1-\rho(A,B)\le C'e^{-c\beta}.
\]

Resample \(B\) with \(C=D=B_*\). The constant flat path has zero cost. A ball of radius \(1/\beta\) about this path, including the endpoint frames near identity, has at least polynomially small Haar measure and bounded \(\beta\) times cost. The normalising integral in the nonnegative-cost convention is at most one. Hence the resampling probability of the indicated endpoint ball is at least \(c_0\beta^{-p}\) for some finite \(p\). It follows that

\[
 Q\ge c_1\beta^{-p}e^{c\beta}\ \longrightarrow\ \infty
 \qquad\text{at fixed }L,m .
\]

The estimate fails even though the finite-box transfer gap is positive. It fails through a rare conditional preparation involving two global windings. The construction gives no upper bound on the energy of a normalisable continuum excitation.

## 4. What survives the test

To infer a continuum result by this method one could fix a physical time \(b\), let \(ma\to b\), \(La\to\infty\) along an independently defined continuum trajectory, and prove \(Q\le Q_*<2\) there. The strong-coupling estimate does not provide this. The winding obstruction takes a different order of limits and its constants have no demonstrated uniformity along that trajectory. A bound confined to surviving local preparations could avoid controlling some global windings altogether.

If the required construction also supplied converging centred physical correlations with bounded norms for a dense family, a uniform energy lower bound \(E_*>0\) would give \(C_f(t)\le C_f(0)e^{-tE_*/\hbar}\) in the limit. For each \(0<E<E_*\), integration of the positive spectral measure then gives \(\mu_f((0,E])\le e^{tE/\hbar}C_f(t)\to0\). Density extends the vanishing projection to the full vacuum representation. The construction and the estimate along the correct trajectory remain unproved.

## References and scope

The calculations above supply the stated constants directly. For the underlying transfer construction see [M. Lüscher, 1977](https://doi.org/10.1007/BF01614090). For maximal correlation and tensor products see [R. Peyre](https://arxiv.org/abs/1004.1602). The projection-square argument is related to the finite-chain methods discussed by [D. Gosset and E. Mozgunov](https://arxiv.org/abs/1512.00088). For conditional functional inequalities and covariance estimates compare [G. Menz](https://arxiv.org/abs/1309.0862). The continuum requirements are those of [A. Jaffe and E. Witten, sections 3–4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6).
