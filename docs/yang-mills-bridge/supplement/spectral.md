# Can a whole excitation have arbitrarily small energy?

**Result.** One bounded open region and one fixed positive Euclidean time separation suffice to test a common energy threshold. The test uses all complex linear combinations of local preparations there. At a Wilson cutoff it can be expressed using two independent continuations of the same time slice. An explicit estimate below rules out one class of attempts to prove it. The continuum construction and the decisive lower bound for the weak-bare-coupling trajectory remain open.

## What has to integrate to zero?

Work in a nontrivial physical vacuum representation on continuous, unbounded spacetime. Let \(H\ge0\) be self-adjoint with \(\ker H=\mathbb C\Omega\), \(\|\Omega\|=1\). Put \(\mathcal K=\Omega^\perp\), \(P(B)=\mathbf1_B(H)\) and \(m=\inf\sigma(H|_{\mathcal K})\). For \(v\in\mathcal K\) the relevant integral is

\[
  \mu_v((0,\Delta))=\int_{(0,\Delta)}\langle v,P(dE)v\rangle
                 =\|P((0,\Delta))v\|^2.
\]

Here \(\langle v,P(dE)v\rangle\) denotes the scalar spectral measure. It need not have a density. The lower endpoint excludes the vacuum, and the upper endpoint allows weight exactly at \(\Delta\). Vanishing for all \(v\) is equivalent to \(m\ge\Delta\). A nonzero finite-norm \(v\) places positive weight in some finite interval \((0,N]\), so \(m<\infty\).

Spacetime smearing makes a vector, for example \(v=(1-|\Omega\rangle\langle\Omega|)\mathcal O(f)\Omega\) with \(f\) smooth and compactly supported. Integration over a region of \(\mathbb R^4\) does not perform the spectral projection. Even \(\int f=0\) only forces the Fourier transform to vanish at zero momentum. A compactly supported integrable time filter has an entire Fourier transform by differentiation under the integral. If it vanishes on a frequency interval, it vanishes identically. Exact band selection generally requires information beyond a compact time interval.

An integer excitation count alone cannot supply a lower energy. In units \(c=\hbar=1\), a massless free boson has a one-particle space \(L^2(\mathbb R^3,d^3p)\) in a standard normalization, with \(H_1\) multiplication by \(|p|\). A normalized packet supported in \(\epsilon/2<|p|<\epsilon\) contains exactly one quantum and has all its energy weight below \(\epsilon\). The vacuum is the zero-particle sector. This is a counterexample to the inference from counting alone. The dynamics of pure Yang–Mills theory still have to be used.

## One region and one separation

Fix a physical time \(s>0\) independently of \(m\). For a preparation \(F\) let \(v_F\) be its centred physical vector, and set

\[
 S_F=\|v_F\|^2,\qquad
 C_F(t)=\langle v_F,e^{-tH/\hbar}v_F\rangle .
\]

In a vacuum net of bounded observables with translation covariance, the forward-cone spectrum condition, global vacuum cyclicity and weak additivity, the Reeh–Schlieder theorem gives density of \(\mathcal A(O)\Omega\) for any one open double cone \(O\). Projecting off the vacuum gives density in \(\mathcal K\). Weak additivity means that translates of each such region's algebra generate the global algebra in the vacuum representation. A field construction must justify its corresponding cyclicity statement.

**A Euclidean version with explicit hypotheses.** Take one bounded open \(O_E\) with closure at strictly positive Euclidean time. Use all strictly time-ordered products of renormalized gauge-invariant fields smeared inside it, the identity and finite complex linear combinations. Suppose the reconstruction gives Hilbert vectors \(V_\ell(x)\) for each ordered list of field labels \(\ell\) on the open domain

\[
 D_n=\{x=(x_1,\ldots,x_n):0<t_1<\cdots<t_n,\ \mathbf x_i\in\mathbb R^3\}.
\]

Assume the reflected Gram kernels \(K_\ell(y,x)=\langle V_\ell(y),V_\ell(x)\rangle\) are jointly real analytic on \(D_n\times D_n\), smearings integrate these vectors, and all such smeared products over unrestricted \(D_n\), together with \(\Omega\), span densely. These are explicit sufficient assumptions on separated insertions. One can also start with a proved Euclidean cyclicity theorem. Reflection positivity alone gives no such assertion.

To see the density reduction, fix \(x_0\in D_n\). Expand \(K_\ell(y,x)\) in powers of \(y-x_0,x-x_0\), with coefficients \(c_{\alpha\beta}\). Divided forward differences of \(V_\ell\) of multi-order \(\alpha\), divided also by \(\alpha!\), converge in norm to vectors \(w_\alpha\). Indeed inner products of any two such approximants at independent mesh sizes tend to \(c_{\alpha\beta}\) by differentiating the scalar analytic kernel. Taking equal orders proves the Cauchy property. Absolute convergence on a smaller polydisc gives \(\sum_\alpha\|w_\alpha\||x-x_0|^\alpha<\infty\) there, since \(\|w_\alpha\|^2=c_{\alpha\alpha}\) and the coefficients obey geometric bounds. Substituting the kernel series into the squared norm of \(V_\ell(x)-\sum_\alpha w_\alpha(x-x_0)^\alpha\) gives zero.

Thus every scalar matrix element against a fixed Hilbert vector is real analytic. Orthogonality to all the local smearings forces that matrix element to vanish on a nonempty open subset of \(D_n\) by testing in separated small boxes. The connectedness of \(D_n\) gives vanishing throughout. Apply this to every list and use global density. This proof needs no coincident point products and asserts no sharp-time cyclicity. It concerns the complete vacuum sector generated by the specified observables.

**Exact test.** For either dense centred family,

\[
 \boxed{\displaystyle
 \sup_{F:\ S_F>0}\frac{C_F(2s)}{S_F}
       =\|e^{-2sH/\hbar}|_{\mathcal K}\|
       =e^{-2sm/\hbar}.}
 \tag{1}
\]

The first equality follows by continuity of the quadratic form of a bounded positive operator on unit vectors. The second follows by spectral calculus. More explicitly, if \(P((0,E])\ne0\), choose a unit vector in its range. A normalized local vector within distance \(\epsilon\) has at least \(1-\epsilon^2\) of its weight in that interval. Its quotient is at least \((1-\epsilon^2)e^{-2sE/\hbar}\). Thus a faint band cannot escape the supremum. Local operator norms needed for the approximation can be arbitrarily large.

In particular \(C_F(2s)\le q S_F\) with one \(0<q<1\) proves the proposed zero integral for every state below \(-\hbar\log(q)/(2s)\). There is no need to assume a particle pole, a ladder of levels, or a rate at every time. For a finite list \(F_i\) this test compares the two Gram matrices in positive semidefinite order, including all off-diagonal entries. Checking only the diagonal can fail. For orthonormal slow and fast modes \(u,w\) with transfer eigenvalues \(0.99,0.01\), both \(u+w\) and \(u-w\) have quotient \(0.50\), while their sum has \(0.99\).

## A Wilson probability estimate that would suffice

Consider cutoffs indexed by \(j\) with time spacing \(a_j\to0\), spatial size in physical units tending to infinity and integer \(n_j a_j\to s\). Assume each fixed continuum Euclidean preparation \(F\) has a centred regulated representative \(F_j\), with reflected norm and translated reflected correlation converging at \(0\) and \(2n_j a_j\) to \(S_F,C_F(2s)\). This includes the limits of all cross terms for sums. Renormalization, identification of the continuum theory and nontriviality are separate obligations.

Suppress \(j\). At fixed finite spatial lattice take the stationary time process in the infinite time direction. Write \(P_a\) for its reversible ground-state-normalized transition and \(\pi\) for its stationary law. For symmetric positive transfer kernel \(K\) with normalized positive ground function \(h\) and top eigenvalue \(\lambda_0\), these are

\[
 P_a(x,dy)=\frac{K(x,y)h(y)}{\lambda_0 h(x)}\,dy,\qquad
 \pi(dx)=h(x)^2 dx ,
\]

where \(dx\) is product Haar probability. Work with physical gauge-invariant functions and the correct reflected adjoint. For positive-time path functions in this Markov representation let \(g(x)=\mathbb E[F_j\mid X_0=x]\). Conditioning the two reflected halves independently on their common slice gives \(S_j=\int|g|^2d\pi\). Translating each half out by \(n=n_j\) steps gives \(C_j=\|P_a^n g\|_2^2\), the correlation at separation \(2na\). This argument uses actual path representatives. Any more general reconstructed fields must justify the same representation or use (1) directly.

Draw \(X\sim\pi\). Given \(X\), draw \(Y,Y'\) independently with law \(P_a^n(X,\cdot)\). Then

\[
 S_j-C_j=\mathbb E\operatorname{Var}(g(Y)\mid X)
         =\tfrac12\mathbb E|g(Y)-g(Y')|^2.                 \tag{2}
\]

For a complex variable the conditional variance is the conditional mean squared modulus of its fluctuation. The exact missing inequality in this formulation is

\[
 \boxed{\displaystyle \exists\,\eta\in(0,1)\quad
    \forall\ \text{fixed }F:\quad
    \liminf_j\left[\tfrac12\mathbb E|g(Y)-g(Y')|^2-\eta S_j\right]\ge0 .}
 \tag{3}
\]

Here \(g,Y,Y'\) vary with \(j,F\) as appropriate. This implies (1) with \(q=1-\eta\), and a positive continuum gap gives such an \(\eta\). The order of quantifiers permits a different error tending to zero for each preparation. Taking a supremum over cutoff-dependent probes before the limit would add an unnecessary condition.

### An average over scalar thresholds

There is an equivalent existence test using conditional probabilities. Let \(h_r\) be the four nonnegative functions \((\pm\Re g)_+,(\pm\Im g)_+\), with \(z_+=\max(z,0)\) for real \(z\). For \(t>0\) set

\[
 p_{r,t}(X)=P_a^n(X,\{y:h_r(y)>\sqrt t\}),\qquad
 I_j=\sum_r\int_0^\infty\mathbb E[p_{r,t}(1-p_{r,t})]\,dt .
\]

These thresholds refer to the size of a preparation. The energy interval in the first section has a different role. Integrating indicators gives \(\sum_r\int\mathbb E p_{r,t}\,dt=S_j\). A useful pair of estimates is

\[
 \frac{S_j-C_j}{2}\le I_j\le\sqrt{S_j^2-C_j^2}.             \tag{4}
\]

Indeed \(I_j=\tfrac12\mathbb E\sum_r|h_r(Y)^2-h_r(Y')^2|\) by conditional independence. Put \(B=\mathbb E\sum_r h_r(Y)h_r(Y')\ge C_j\ge0\), since splitting signs removes negative cross terms. Cauchy–Schwarz on the differences and sums gives \(\sqrt{(S_j-B)(S_j+B)}\). For the lower bound use \(|u^2-v^2|\ge(u-v)^2\) for \(u,v\ge0\) and \(|g(Y)-g(Y')|^2\le2\sum_r(h_r(Y)-h_r(Y'))^2\).

Consequently \(\liminf_j(I_j-\kappa S_j)\ge0\) for each fixed \(F\) with common \(0<\kappa<1\) suffices for

\[
             m\ge-\frac{\hbar}{4s}\log(1-\kappa^2).
\]

Conversely (3) gives \(\kappa=\eta/2\). One could bound \(I_j\) from below by proving that a fraction \(\alpha>0\) of the weight \(p_{r,t}\,d\pi\,dt\) summed over \(r\) has \(p_{r,t}\le1-\delta\), up to vanishing error. Then \(\kappa=\alpha\delta\). This avoids any worst-case estimate over boundary configurations and thresholds. It still requires constants shared by the entire family.

## A test directly involving changes of Wilson action

In a conditional path starting at \(X\), let \(Y=X_n\) and retain an endpoint at \(M>n\). Conditional on the endpoints, the interior density is proportional to \(\prod_{k=0}^{M-1}K(X_k,X_{k+1})\) relative to product Haar measure, because all intermediate ground functions cancel. Write \(A\) for the negative logarithm of this product, up to endpoint constants. In temporal gauge this is the Wilson action on the slab with the appropriate boundary weights.

Let \(R\) be any Haar-measure-preserving involution of the interior variables at fixed endpoints. Independent mixtures are allowed. For a path \(\xi\) propose \(R\xi\) and accept with probability

\[
        b_R(\xi)=\min(1,e^{-[A(R\xi)-A(\xi)]}).
\]

The accepted probability density in either direction is proportional to the smaller of the two Boltzmann weights, so the updated path has the original conditional law. For \(Y_R=(R\xi)_n\), define

\[
 J_j=\mathbb E\big[b_R(\xi)|g(Y)-g(Y_R)|^2\big].
\]

Writing the accepted-or-rejected output as \(Y^*\), this is \(\mathbb E|g(Y)-g(Y^*)|^2\). Subtract \(\mathbb E[g(Y)\mid X]\) from both terms. The bound \(|u-v|^2\le2(|u|^2+|v|^2)\) and invariance give \(J_j\le4(S_j-C_j)\). Thus a constructive sufficient estimate is

\[
   \liminf_j(J_j-\rho S_j)\ge0,\qquad 0<\rho<4
   \quad\text{common to all fixed }F.                       \tag{5}
\]

This gives (3) with \(\eta=\rho/4\). One may choose different moves for each preparation and cutoff. A composition of invariant updates also works using the actual total squared displacement. The acceptance formula removes the unknown ground function from the proposed move. Computing the outer expectation and the conditional preparation \(g\) still requires the true vacuum law.

### Two obstructions to this strategy

**A move confined to a vanishing time interval fails.** Suppose the invariant update leaves \(X_{n-r}\) fixed for \(1\le r\le n\). Conditioning there gives

\[
 J_j\le4\big(\|g\|^2-\|P_a^r g\|^2\big).
\]

The bounded positive-time region leaves room to translate a preparation inward by a fixed physical time \(d>0\). For representatives respecting this support and translation, write \(g=P_a^k f\), \(ka\to d\), where \(\|f\|^2\) stays bounded by convergence of the shifted reflected norm. By the spectral theorem for the self-adjoint contraction \(P_a\),

\[
 J_j\le4\|f\|^2\sup_{0\le x\le1} x^k(1-x^r)
 =4\|f\|^2\frac{r}{k+r}\left(\frac{k}{k+r}\right)^{k/r}.
 \tag{6}
\]

The maximum follows by differentiation. If \(ra\to0\), this tends to zero even if every spatial link changes and every proposal is accepted. This rules out (5) for any surviving nonzero test with this support property. A method accumulating many updates must estimate their combined effect across a physical time interval.

There is also a qualitative version without the translated preparation. If the correlations converge at every fixed positive separation, then for \(ra\to0\) and every fixed \(t>0\), monotonicity gives \(\liminf_j\|P_a^r g\|^2\ge C_F(t)\). Take \(t\downarrow0\) and use strong continuity to obtain \(\|P_a^r g\|^2\to S_F\). This yields the same obstruction without the rate in (6).

**A fixed spatial patch can also fail.** Suppose a nonzero centred exterior slice variable \(w_j\) survives in the same physical Hilbert space, with convergent norms and inner products against the preparations, and every proposed move fixes \(w_j(Y)\). Then \(J_j\le4\|g-w_j\|^2\) by stationarity. Density supplies fixed preparations approximating the limiting exterior vector arbitrarily well, contradicting (5). This obstruction assumes existence of such a time-slice variable. It says nothing against a move whose support grows as needed. Pure gauge changes already give \(J_j=0\) identically.

## Following weight through the cutoff limit

For a separate check suppose the continuum space is separable and choose a sequence of centred local vectors \(v_i\) with dense span. Define

\[
 \nu=\sum_{i\ge1}2^{-i}\frac{\mu_{v_i}}{1+\|v_i\|^2},
 \qquad L(t)=\int e^{-tE/\hbar}\,d\nu(E).
\]

This one finite positive measure detects all spectral bands. For any Borel set \(B\), \(\nu(B)=0\) iff \(P(B)|_{\mathcal K}=0\), since every summand is nonnegative and the projection is bounded. Thus a single weighted autocorrelation suffices **as a function of time**. Its value at one time does not replace the supremum in (1).

Form \(\nu_j\) analogously with the regulated vectors and their own norm denominators. Suppose the individual centred norms and correlations converge at all integer multiples of a physical \(b>0\), using a regulated step \(b_j\to b\). Push the measures to \([0,1]\) by \(x=e^{-b_j E/\hbar}\) and \(x=e^{-b E/\hbar}\), respectively. All nonnegative integer moments converge by the geometric bound on the tails, including moment zero. Polynomial approximation gives weak convergence of these finite measures. For any \(E_*<\Delta\), a genuine gap \(\Delta\) then implies

\[
             \nu_j([0,E_*])\longrightarrow0.
\]

Indeed for \(E_*<E'<\Delta\) the image lies eventually in the closed interval \([e^{-bE'/\hbar},1]\), which has limiting measure zero. Conversely if this disappearance holds for every \(0<E_*<\Delta\), apply the open-set lower bound for weak convergence to \((e^{-bE'/\hbar},1]\) with \(0<E'<E_*<\Delta\). Its preimage eventually lies below \(E_*\), giving zero limiting mass there. Increase \(E'\) to \(\Delta\). The argument permits arbitrarily faint cutoff modes and makes no claim about an atom right at the edge.

Equivalently, with \(M_p=\int E^{-p}d\nu\) for positive integers \(p\),

\[
 \lim_{p\to\infty} M_p^{1/p}=1/m,\qquad
 M_p=\frac1{(p-1)!\hbar^p}\int_0^\infty t^{p-1}L(t)\,dt .
\]

Use \(1/0=\infty\). The first identity follows by bounding below with the positive mass of \((0,E_*]\) for every \(E_*>m\) and above by \(\nu(\mathbb R)m^{-p}\) if \(m>0\). The second follows by integrating a nonnegative exponential. Mere finiteness at every order fails to prove a gap. The probability measure \(\sum_{k\ge1}2^{-k}\delta_{1/k}\) has all inverse moments finite while their roots are at least \(p/2\) by taking \(k=p\). Conversely \((1-1/j)\delta_1+j^{-1}\delta_{1/j^2}\) converges to a gapped measure although its first inverse moment diverges along the sequence. Taking inverse moments before the limit can impose a much stronger condition.

## Scope and references

The argument proves the reductions, the constants and the update obstruction. It does not construct four-dimensional Yang–Mills theory, prove (3) along its scaling trajectory or exhibit moves meeting (5). Its conclusions apply separately to each group for which the hypotheses are established. No universal numerical gap across groups is required.

The accompanying spectral.py checks (2), (4), the acceptance bound and (6) with exact rational arithmetic in a reversible three-state example. It also illustrates the inverse-moment limit. These finite checks do not test the Yang–Mills dynamics.

- A. Jaffe and E. Witten, [Quantum Yang–Mills Theory, §§3–4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6), for the target and spectral definition.
- C. J. Fewster and K. Rejzner, [Algebraic Quantum Field Theory – an introduction, §5.2](https://arxiv.org/pdf/1904.04051#page=25), for bounded local algebras, weak additivity and Reeh–Schlieder.
- M. R. R. Hoole, A. Jaffe and C. D. Jäkel, [Quantization Domains, §1.2 and Theorem 2](https://arxiv.org/pdf/1304.6138), for a Euclidean cyclicity theorem under their field bounds. The analytic-kernel argument above states its own assumptions.
- G. F. Lawler and A. D. Sokal, [Bounds on the \(L^2\) spectrum for Markov chains and Markov processes](https://www.ams.org/journals/tran/1988-309-02/S0002-9947-1988-0930082-9/S0002-9947-1988-0930082-9.pdf), for the conductance method. Equation (4) is proved here directly for individual preparations.
