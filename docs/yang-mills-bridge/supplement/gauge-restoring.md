# Can the gauge vacuum supply its own restoring force?

**A regulated result and a limitation.** Keep continuous time and every spatial link of a pure \(SU(2)\) gauge theory. The vacuum itself determines a possibly very inhomogeneous restoring term. At strong electric coupling we derive a gap above that same vacuum, independent of box size. At weak electric coupling we exhibit a negative value of the *full pointwise* curvature expression even on gauge-invariant tests. Its vacuum average remains the question. Neither result constructs the four-dimensional continuum.

## The Hamiltonian and the two thresholds

Use units \(\hbar=c=1\). Take a periodic cubic spatial lattice of even side \(L\ge4\) in lattice units, \(N=L^3\) vertices, \(3N\) links and \(3N\) plaquettes. Use normalized product Haar measure on \(M=SU(2)^{3N}\). Fix the bi-invariant metric with orthonormal generators \(T_a=-i\sigma_a/2\) for the three Pauli matrices. The physical functions are invariant under \(U_{xy}\mapsto g_xU_{xy}g_y^{-1}\). With \(\Delta\le0\) the product Laplacian and \(U_p\) the ordered plaquette product, set

\[
 H=\kappa(-\Delta+V),\qquad
 V=\sum_p t_p(1-\tfrac12\operatorname{tr}U_p),\qquad
 0\le t_p\le t,\quad\kappa>0 .
\]

The \(t_p\) are dimensionless ratios of magnetic to electric coefficients. Constant weights give the pure Kogut–Susskind Hamiltonian in this normalization. Allowing different weights tests spatial variation.

* If \(t\le1/(50\sqrt3)\), the physical spectral gap is at least \(3\kappa/10\), for every such box and choice of weights.
* For \(t_p=t\ge20\), no pointwise nonnegative Bochner bound holds on all physical tests in any of these boxes. These sufficient thresholds make no claim about a phase transition.

## Where the vacuum enters

Ellipticity on a connected compact manifold gives compact resolvent. Strict positivity of the heat kernel gives a simple, smooth, positive normalized ground state \(\psi\), invariant by symmetry. Write \(E_0=\kappa\epsilon\), \(u=\log\psi\), \(d\mu=\psi^2\,dU\). Direct differentiation gives

\[
 \Delta u+|\nabla u|^2=V-\epsilon,\qquad
 \psi^{-1}(H-E_0)\psi=-\kappa\mathcal L,\qquad
 \mathcal L=\Delta+2\nabla u\cdot\nabla .
\]

Thus the energy form of \(\psi f\) above the vacuum is \(\kappa\int|\nabla f|^2d\mu\), and orthogonality means \(\int f\,d\mu=0\). The change of measure is unitary. An absolute lower bound for \(H\) alone would miss the subtraction.

Write \(D_e^a\) for differentiation by \(U_e\mapsto e^{sT_a}U_e\), using any fixed orientation per link, and \(D_e\) for the three components. Define the matrix \(M_{ed}(f)_{ab}=D_e^aD_d^b f\), using the Frobenius norm on matrices. Inverting an orientation changes a mixed block \(e\ne d\) by orthogonal frame changes. These derivatives generate isometries, hence commute with \(\Delta\) and differentiate inner products of gradients by the product rule. For real smooth \(f\) this gives

\[
\begin{split}
 \Gamma_2(f)&=\tfrac12\mathcal L|\nabla f|^2-
        \langle\nabla f,\nabla\mathcal L f\rangle\\ 
 &=\sum_{e,d}|M_{ed}(f)|^2-2\nabla^2 u(\nabla f,\nabla f),\\ 
 \int\Gamma_2(f)d\mu&=\int(\mathcal L f)^2d\mu .
\end{split}
\]

Here \(\nabla^2\) is the Riemannian Hessian. The symmetric part of the full block matrix is this Hessian, since geodesics are group exponentials. The antisymmetric part comes from the Lie bracket and has squared norm \(\tfrac12|\nabla f|^2\), since \(\sum_{a,b}|\sum_c\varepsilon_{abc}v_c|^2=2|v|^2\). Integration by parts proves the last identity.

## What a local colour rotation forces

Orient all six links at vertex \(x\) outwards. Gauge invariance there implies \(\sum_{d\ni x}D_d f=0\). Differentiating in link \(e\ni x\) and applying Cauchy–Schwarz gives

\[
 \sum_{d\ni x,\ d\ne e}|M_{ed}(f)|^2
 \ \ge\ \tfrac15 |M_{ee}(f)|^2
 \ \ge\ \tfrac1{10}|D_e f|^2 .
\]

The last step retains just the antisymmetric part. The other endpoint supplies five different links. Mixed norms survive reorientation. Reversing the derivative order in the same-link block transposes the matrix without changing its Frobenius norm. Counting the diagonal once gives the pointwise estimate

\[
 \sum_{e,d}|M_{ed}(f)|^2\ \ge\ \tfrac7{10}|\nabla f|^2 . \tag{1}
\]

This positive term holds at every coupling, including on flat connections. Gauge rotations themselves carry no physical excitation. It is the transformation of a derivative of an invariant function that forces the bound. The vacuum Hessian can oppose it.

## Bounding the unknown vacuum Hessian

Let \(b_{ef}=\sup_M|M_{ef}(u)|\) for \(e\ne f\), \(r_e=\sum_{f\ne e}b_{ef}\) and \(B=\max_e r_e\). The same differentiated gauge identity shows \(|M_{ee}(u)|\le r_e\) in either orientation. Set \(b_{ee}=r_e\). The symmetric matrix of block norms now has row sums at most \(2B\), so \(\|\nabla^2u\|_{\rm op}\le2B\) by the row-sum bound.

For distinct \(e,f\), choose an endpoint of each, exclusive to that link of the pair, of the same lattice parity. This is possible even if they meet, by choosing their two other endpoints. The two sets of incident links are disjoint. Orient \(e,f\) out of the chosen vertices. Put \(C=M_{ef}(u)\). Each component of \(D_f u\) is invariant at the chosen endpoint of \(e\). The one-vertex estimate above, now **including** the diagonal, gives \((1/2+1/10)|C|^2\) as a lower bound for the squared derivatives of \(C\) on that star. Interchange the links and add to get

\[
 |\nabla C|^2\ge\tfrac65 |C|^2.
\]

Twice differentiating the equation for \(u\) with the two commuting Killing fields gives

\[
 \mathcal L C=M_{ef}(V)-2\sum_d M_{de}(u)^{\mathsf T}M_{df}(u).
\]

At a maximum of \(|C|^2\), use \(0\ge\tfrac12\mathcal L|C|^2=|\nabla C|^2+\langle C,\mathcal LC\rangle\). Dividing by \(b_{ef}\) when positive gives

\[
 \tfrac65 b_{ef}\le\sup|M_{ef}(V)|+2\sum_d b_{de}b_{df}.
\]

A mixed plaquette derivative in two unit directions inserts two generators of operator norm \(1/2\) among unitaries. Its normalized trace has absolute value at most \(1/4\), so its three-by-three matrix has Frobenius norm at most \(\sqrt3/4\). Each link meets four plaquettes, each with three other links. For fixed \(e\), summing over \(f\ne e\), the product terms with \(d=e\), \(d=f\), and \(d\) distinct from both cost at most \(B^2\) each before the factor two. Thus

\[
 \tfrac65 B\le 3\sqrt3\,t+6B^2 . \tag{2}
\]

Scale all \(t_p\) continuously from zero to their stated values. At fixed volume the simple positive eigenfunction varies continuously in \(C^2\) by isolated-eigenvalue perturbation and elliptic regularity. Hence \(B\) starts at zero and cannot cross the interval between the roots of (2) while they are distinct. Up to \(t=1/(50\sqrt3)\), including the endpoint by continuity, \(B\le1/10\).

Consequently \(\Gamma_2(f)\ge(7/10-4B)|\nabla f|^2\ge(3/10)|\nabla f|^2\) for invariant \(f\). Integrate and test an eigenfunction of \(-\mathcal L\) with positive eigenvalue \(\lambda\) to get \(\lambda^2\ge3\lambda/10\). The physical sector is reducing and contains nonconstant plaquette functions. This proves the first assertion about the complete physical spectrum in each box.

## A pointwise obstruction that survives the gauge constraint

Now set all \(t_p=t\). First assign centre signs to the positive links in direction \(j\) at site \(x\) by \((-1)^{\sum_{i<j}x_i}I\). Every plaquette is \(-I\) by parity. Multiply links crossing the periodic boundary in directions 1 and 2 by \(i\sigma_1\) and \(i\sigma_2\), respectively. The wrapping matrices anticommute. Only the \(L\) plaquettes crossing both cuts change sign. At this configuration \(U_*\),

\[
 V(U_*)=2t(3N-L),\qquad \epsilon\le3Nt
\]

by the constant Haar trial state. Global conjugation by either wrapping matrix, followed by a centre flip on the opposite cut, fixes \(U_*\) and preserves the Hamiltonian. In the link frames the two tangent actions are half-turns about different axes, with no common fixed vector on any link. Thus \(\nabla u(U_*)=0\). For \(W=-2u\),

\[
 \Delta W(U_*)=2(\epsilon-V(U_*))\le-(6N-4L)t . \tag{3}
\]

We must still show that invariant tests can exploit (3) despite their positive second-derivative cost. The stabilizer consists only of the global centre, since the two wrapping holonomies have only central elements in their common centralizer. The effective gauge action is free here. Write \(K_\xi\) for the infinitesimal gauge field generated by vertex vectors \(\xi\), and

\[
 (B_*\xi)_e=K_\xi(U_*)_e=\xi_x-\operatorname{Ad}(U_e)\xi_y,\quad
 D=B_*^{\mathsf T}B_*,\quad e=(x,y).
\]

There are \(3N\) vertical and \(6N\) horizontal dimensions. Choose an orthonormal horizontal basis \(h_\alpha\). There exist smooth invariant \(f_\alpha\) with these gradients and zero horizontal-horizontal Hessian at \(U_*\). In a normal tube around the compact orbit, take the linear functions \(\langle h_\alpha,v\rangle\) on the normal exponential slice at \(U_*\), transport by the gauge action and cut off radially inside the tube. The stabilizer acts trivially, so this is well defined. Linearity along normal geodesics gives the Hessian claim.

For an orthonormal eigenbasis \(D\xi_i=\lambda_i\xi_i\), the vertical unit vectors are \(K_{\xi_i}/\sqrt{\lambda_i}\) at \(U_*\). Differentiate \(K_\xi f_\alpha=0\) to get
\(\nabla^2f_\alpha(Y,K_\xi)=-\langle h_\alpha,\nabla_Y K_\xi\rangle\).
Counting each Hessian entry involving a vertical direction at most twice gives

\[
 \sum_\alpha|\nabla^2f_\alpha|^2
 \le 2\sum_i\lambda_i^{-1}|\nabla K_{\xi_i}|^2
 \le 12\operatorname{Tr}D^{-1}.
\]

Indeed the bi-invariant connection differentiates invariant fields by half the bracket. On a link the squared derivative norm is
\(\tfrac12|\xi_x+\operatorname{Ad}(U_e)\xi_y|^2\le|\xi_x|^2+|\xi_y|^2\).
Each vertex occurs six times.

**The trace costs only order \(N\).** In the adjoint representation the centre signs disappear and the wrapping rotations become diagonal sign changes. Each colour has one or two antiperiodic directions. Fourier modes have eigenvalues \(4\sum_j\sin^2(\pi q_j/L)\), with the momenta \(q_j\) integer or half-integer accordingly and \(-L/2\le q_j<L/2\). Put \(m=\lceil\max_j|q_j|\rceil\). For \(s=1,2\) half-integer directions the shell contains at most \(F_s(m)-F_s(m-1)\le24m^2\) points, where \(F_s(m)=(2m)^s(2m+1)^{3-s}\) counts the unrestricted cube. Each eigenvalue is at least \(16(m-1/2)^2/L^2\ge4m^2/L^2\). Summing \(1\le m\le L/2\) gives at most \(3N\) per colour, hence \(\operatorname{Tr}D^{-1}\le9N\).

At a critical point of invariant \(W\), its Hessian annihilates all vertical vectors by the same differentiation identity. Its horizontal trace is therefore (3). Restoring the antisymmetric contribution \(\tfrac12\) per gradient gives

\[
 \sum_\alpha\Gamma_2(f_\alpha)(U_*)\le
 108N+3N-(6N-4L)t<0\qquad(t\ge20).
\]

Some physical test has strictly negative pointwise curvature, even with the entire positive Hessian square retained. This conclusion persists on a neighborhood by continuity. The weight of that neighborhood under the vacuum and the gradient cost of localizing a test there are separate issues.

## One next inequality

On a candidate continuum trajectory the usual coefficients scale as \(\kappa\propto g_0^2/a\), \(t\propto g_0^{-4}\). Small bare \(g_0\) leaves the domain of (2). The large-\(t\) example rules out directly continuing the pointwise method. It gives no low-energy state.

Define \(R_f=\sum_{e,d}|M_{ed}(f)|^2-\tfrac7{10}|\nabla f|^2\ge0\). A sufficient next target is a vacuum-weighted bound on the **positive part** of the log-vacuum Hessian, with \(m_*>0\) in physical energy units independent of the regulators, for every smooth physical \(f\) along that trajectory,

\[
 2\int\!\langle\nabla f,(\nabla^2u)_+\nabla f\rangle\,d\mu
 \le \int R_f\,d\mu+
 \left(\tfrac7{10}-\tfrac{m_*}{\kappa}\right)
 \int|\nabla f|^2d\mu .
\]

Here the positive part replaces negative eigenvalues by zero. This discards favorable curvature, making the target stronger than a gap alone. It allows large local defects if their integrated cost is controlled. The preceding proof verifies it in the small-\(t\) regime with \(m_*=3\kappa/10\). No argument here verifies it at weak bare coupling. Even success would require a nontrivial continuum construction with the same time normalization and surviving physical preparations.

## Sources and scope

* [Kogut and Susskind, Hamiltonian formulation](https://doi.org/10.1103/PhysRevD.11.395) and [Frichter and Robson, equation (1)](https://arxiv.org/pdf/hep-lat/9312060#page=5) give the Hamiltonian background. Only the standard electric and plaquette terms are used here.
* [Shen, Zhu and Zhu](https://arxiv.org/abs/2204.12737) prove strong-coupling functional inequalities and spatial correlation decay for the Euclidean lattice measure. The measure used above is instead the squared Hamiltonian vacuum on a spatial slice.
* [Mondal](https://doi.org/10.1007/JHEP12(2023)191) discusses a conditional curvature route on gauge orbit space. The obstruction above concerns the specified finite product metric and its actual vacuum transform. The constants, mixed-derivative argument and twisted test are derived here.
