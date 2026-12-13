# Three things a literal translation cannot preserve

An original argument can be correct and yet become false after translation. Here is an exact limitation on a bridge that identifies a physical wave with a sharp path. It is useful because the proof allows an arbitrary correlated vacuum. Its conclusion cannot be avoided simply by changing an independent probability law into a correlated one.

## The obstruction without a lattice

Suppose \(q\) is a closed nonnegative energy form above a unique vacuum, and \(v\) is a nonzero centred state of finite energy made from one sharp planar circuit. Suppose that nearby parallel translates \(v_s\) satisfy all three properties.

1. A small spatial translation changes the state continuously in norm, \(v_s\to v\).
2. The energies \(q[v_s]\) stay bounded by a common \(B\). Translation invariance would make them equal.
3. Distinct parallel copies have zero cross energy, \(q(v_s,v_t)=0\) for \(s\ne t\), as would hold for a sum of strictly independent derivative costs attached to disjoint paths.

Choose distinct \(s_j\to0\). Then

\[
 v^{(N)}=\frac1N\sum_{j=1}^N v_{s_j}\longrightarrow v,
 \qquad q[v^{(N)}]\le B/N.
\]

Lower semicontinuity of a closed positive form gives \(q[v]=0\). This is impossible for the stipulated nonzero centred vector. This argument does not require assuming a positive spectral gap.

In fact, if \(q[v_s]=q[v]\), norm continuity already forces \(q(v_s,v)\to q[v]\). To see it, \(v_s\) is bounded in the form norm, and every weakly convergent subsequence in that Hilbert space has limit \(v\) by norm convergence in the original space. The form norms converge as well. Thus \(q[v_s-v]\to0\). This proof also works for a continuous symmetry that preserves the form. It quantifies the cross energy the comparison must retain.

For a nontrivial finite-energy state the nearby paths therefore cannot remain independent in the energy bookkeeping. The geometry's rule to combine the whole wave before squaring is compatible with the needed cross term. Its size and scale still have to be derived. An alternative is that sharp paths never yield finite-energy vectors. A theory built from smooth averages of fields can have that property without any inconsistency.

## A quantitative check with a correlated SU(2) law

The following second argument is conditional. It tests a particular proposed identification, and does not equate the quantum Hamiltonian and Euclidean Wilson regulators. Suppose a nested family has isometric, energy-preserving pullback along subdivided raw paths, the vacuum expectation law is consistent under the same map, and the form at refinement \(n\) is

\[
 q_n[F]=\kappa_n\int\sum_e|\nabla_e F|^2\,d\mu_n .
\]

Use the unit three-sphere metric on \(SU(2)\), one common coefficient per link, and subdivision into \(n\) equal pieces along each coarse edge. The probability \(\mu_n\) may correlate the links. For a fixed coarse circuit, the derivative in each child link is an isometric translate of the old derivative. Applying this to one coarse reading of nonzero energy forces \(\kappa_n=\kappa_1/n\).

Assume further that around a single fine plaquette, conditioned on the other data, one link \(x\in S^3\) has density proportional to \(\exp(v\cdot x)\), with \(|v|\le t_n\). Extra conditioning is allowed on a larger probability space having \(\mu_n\) as marginal. For example, the four-dimensional Wilson law with weight \(\exp(\beta\sum_p\operatorname{tr}U_p/2)\) has this conditional form with \(t_n=6\beta\) by counting the six adjacent plaquettes. This local fact does not establish the assumed consistency of Wilson laws at successive scales.

Let \(Z=\tfrac12\operatorname{tr}U_p\). Conditioned on the other links \(Z=w\cdot x\) with \(|w|=1\). For each of its four links \(|\nabla Z|^2=1-Z^2\). We will prove

\[
 \operatorname{Var}(Z)\ge\frac{\mathbb E(1-Z^2)}{3+2t_n}.
\]

For the conditional probability use its symmetric generator \(L=\Delta+\nabla(v\cdot x)\cdot\nabla\). Write \(h=v\cdot x\) and \(d=\mathbb E(1-Z^2)\) for the conditional value. Then \(LZ=-3Z+v\cdot w-hZ\). By integration by parts,

\[
 \mathbb E(LZ)^2=
 \mathbb E[(3+h)(1-Z^2)]+\mathbb E[Z(v\cdot w-hZ)] .
\]

For \(v\ne0\), rotational symmetry implies \((v\cdot w)\mathbb E Z=(w\cdot v/|v|)^2\mathbb E h\le \mathbb E h\), since the exponential tilt gives \(\mathbb E h\ge0\). For \(v=0\) the same inequality holds. Therefore \(\mathbb E(LZ)^2\le(3+2|v|)d\). Cauchy–Schwarz applied to \(d=-\mathbb E[(Z-\mathbb E Z)LZ]\) proves the conditional bound. Average and use the law of total variance.

The centred plaquette has positive norm. Its Rayleigh quotient is at most

\[
 \frac{q_n[Z-\mathbb E Z]}{\operatorname{Var}(Z)}
 \le\frac{4\kappa_1}{n}(3+2t_n).
\]

Thus if \(t_n/n\to0\), no uniform lower bound on this entire family survives. This includes logarithmic growth of the tilt. If all these vectors really belong isometrically to one theory with the very same energies, that theory cannot have a positive lower bound on the vacuum complement. Without that identification the argument concerns a proposed route, and says nothing decisive about the excitation spectrum of the limiting theory.

## What to preserve instead

Preserve physical comparisons averaged over a fixed region, including their inner products, joint correlations and common clock. Prove that their span reaches the physical space. Allow the microscopic representation of a preparation to change with resolution. Demand that the *same physical preparation* has a well-defined limiting energy or positive-time correlation. A label surviving on every grid is insufficient evidence of this.

The assumptions rejected above are a particular representation of path energy and a particular identification across resolutions. Neither is mandated in [Jaffe and Witten, sections 3–4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6). Calling the original problem impossible on their account would be unwarranted.
