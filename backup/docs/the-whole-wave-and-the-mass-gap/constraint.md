# Which constraint could cross the bridge?

The geometry suggests looking for a fixed amount of change in the complete wave under a physical comparison. Here we work out how to make that idea testable on a correlated vacuum. No assumptions about particle numbers, binding potentials or conversion rates enter this argument.

## Two comparisons that cannot do the job

**Translating the entire wave.** Suppose every excited state had to lose a fixed fraction of its overlap when moved a fixed distance in ordinary space. Even a massive free particle fails this requirement. Choose a normalised packet supported at \(|p|\le\epsilon\). Every displacement \(x\) of length \(R\) gives a real overlap loss at most \(\epsilon^2 R^2/(2\hbar^2)\), by \(1-\cos t\le t^2/2\). Its energy is at least \(mc^2\). Taking \(\epsilon\) to zero disproves the proposed necessity. A broad centre of motion can coexist with an energetic internal structure.

**Rotating a local gauge frame.** Every gauge-invariant observable is unchanged by such a rotation. Its overlap loss is zero by definition. The meaningful comparison must change relative data, for example the conjugacy class of a path comparison, or move between genuinely different field configurations. The two routes around one square in Article 7.4 provide an example of relative data.

## The proposed constraint on complete geometry

Work at a resolution where the physical vacuum has a probability law \(\mu\) on configurations after gauge equivalences, and a complete wave is represented relative to that vacuum by \(F\). The vacuum is the constant function. Write \(q[F]\) for its actual energy form **above that vacuum**. In the regulated Hamiltonian calculated in the gauge-vacuum article this change of variables is exact. No such representation of a continuum theory is presumed here.

Take two independent configurations \(X,Y\) sampled from the same vacuum law. The mean squared difference is a geometric measure of the nonconstant part of the wave,

\[
 \tfrac12\mathbb E|F(X)-F(Y)|^2
 =\operatorname{Var}_\mu F=\|F-\int F\,d\mu\|^2 .
\]

Independence here is a choice of two comparisons in a calculation. The coordinates within either configuration can be arbitrarily correlated. If required, the identity follows simply by expanding the square.

Now suppose a path from \(X=X_0\) to \(Y=X_1\) keeps the same one-time distribution \(\mu\) at every parameter \(s\). The parameter is dimensionless and is unrelated to physical evolution. The decisive extra condition concerns the **rate of change along the comparison**. Suppose that for a form core of physical readings the paths give absolutely continuous \(F(X_s)\) and

\[
 \int_0^1\mathbb E|\partial_sF(X_s)|^2\,ds\le C\,q[F] .
\]

The constant \(C\) has units of inverse energy. Integrate the derivative along each path, apply Cauchy–Schwarz and then take expectation. This proves

\[
 \boxed{q[F]\ge(2/C)\operatorname{Var}_\mu F.}
\]

Extend by form closure. For a centred unit vector this is the required lower bound. By the spectral theorem it makes the proposed integral zero throughout \(0<E<2/C\). It also prevents extra zero modes in that representation. This is a **sufficient** criterion. It requires neither a classical minimum amplitude at every point nor a ban on a class of physical states.

## A check that uses the geometry before the spectrum

The preceding estimate would be circular if its constant were obtained from a measured gap. Here is a stronger, locally checkable matrix condition which would give it independently. At finite resolution let the actual vacuum law be the distribution of \(X=T(Z)\) for a vector \(Z\) of independent standard real Gaussians. These are integration coordinates. The map must generate the **true** correlated law. Assume a differentiable \(T\), chain rules and integrability, and an energy form

\[
 q[F]=\int \langle\nabla F(x),B(x)\nabla F(x)\rangle\,d\mu(x).
\]

Here \(B\) includes the physical energy units. Only covectors measuring physical changes are tested. On group manifolds use the chosen metric, or work on the link manifold with invariant functions. At singular points the formula is needed only almost everywhere under \(\mu\). Neither a flat coordinate measure nor a choice of gauge frame is implicit.

**Candidate geometric inequality.** Bound the mean square sensitivity of the map that constructs a configuration, conditioned on its output,

\[
 \boxed{\mathbb E[DT(Z)DT(Z)^*\mid T(Z)=x]\ \le\ K B(x).}
\]

No energy eigenvalue occurs in this inequality. The comparison is on physical covectors and may average over many inputs producing the same output. If \(K\) is bounded in physical units, small changes of the inputs cannot rearrange the physical geometry at an arbitrarily large gain compared with the actual energetic cost.

**Proof.** With \(Z'\) independent and identically distributed, set \(Z_s=Z\cos(\pi s/2)+Z'\sin(\pi s/2)\) and \(X_s=T(Z_s)\). Orthogonal rotation preserves the Gaussian law and \((2/\pi)\dot Z_s\) is standard normal independent of \(Z_s\). Therefore

\[
 \mathbb E|\partial_s F(X_s)|^2
 =\tfrac{\pi^2}{4}\mathbb E\|DT(Z)^*\nabla F(T(Z))\|^2
 \le\tfrac{\pi^2}{4}K q[F].
\]

Thus \(C=\pi^2K/4\). There is a sharper bound. Expand \(F\circ T\) in orthonormal multivariate Hermite polynomials. Its variance sums squared coefficients except the constant, while its integrated squared gradient weights each squared coefficient by its total degree. Therefore the variance is at most the integrated squared gradient. This follows first on polynomials by the one-variable derivative rule, then on the Gaussian Sobolev domain by closure. It gives

\[
 \operatorname{Var}_\mu F\le Kq[F],\qquad \Delta\ge1/K.
\]

For a chosen sequence of regulators it suffices more generally to prove the integrated derivative comparison with a residual tending to zero for each fixed preparation whose variance and energy form converge on a common limiting form core. A norm-dense family alone does not permit passage of unbounded energy forms. The separate spectral argument at one positive time avoids this domain requirement.

## Calibrate it on two solvable waves

Use independent real mode coordinates at finite resolution, with oscillators of unit inertia and angular frequencies \(\omega_j>0\). The ground probability is the product of Gaussians with variances \(\hbar/(2\omega_j)\). In the ground representation \(B=(\hbar^2/2)I\). This follows by inserting the normalised ground Gaussian into the oscillator energy and integrating by parts. For \(T_j(Z)=\sqrt{\hbar/(2\omega_j)}\,Z_j\) the smallest \(K\) for this map is \(1/(\hbar\min_j\omega_j)\). Linear test functions attain the bound.

For the turning response proved earlier, every mode has frequency at least \(\sqrt{\lambda_*}\), so the same \(K\) works as the box grows when the allowed periods fit the response. For a free massless field in a periodic box, remove the zero mode. Then \(K=L/(2\pi\hbar c)\) grows without bound. Quantisation is the same in both tests. Their long-wavelength responses differ. This calculation calibrates the criterion. It does not determine \(K\) for an unknown gauge vacuum.

## Why a local construction can still fail

Suppose a family of readings on neighbouring regions is built from underlying variables in patches. If the squared sensitivity of the output in each patch is at most \(K_0\) in energy units and each input affects at most \(r\) patches, then the full bound is at most \(rK_0\) for block diagonal physical energy. Indeed, sum the input derivatives of all incident patches, square, use \(|\sum_{i=1}^r v_i|^2\le r\sum_i|v_i|^2\), and then sum over inputs. The constants have to survive the refinement. A strict finite dependence range on independent inputs would force separated local correlations to vanish identically beyond that range. That is too restrictive as a general construction.

For a version allowing tails, let \(B\) be block diagonal and let the derivative from input block \(j\) to output block \(i\) obey
\(\|(D_jT_i)^* v_i\|\le a_{ij}\|B_i^{1/2}v_i\|\).
Assume deterministic bounds with row sums at most \(R\) and column sums at most \(S\). Weighted Cauchy–Schwarz gives

\[
 \sum_j\Big\|\sum_i(D_jT_i)^*v_i\Big\|^2
 \le S\sum_{ij}a_{ij}\|B_i^{1/2}v_i\|^2
 \le SR\sum_i\|B_i^{1/2}v_i\|^2 .
\]

Thus \(K\le SR\). Uniform summability is a concrete sufficient condition on how disturbances of a vacuum configuration spread. Fitting a decay length by assuming the gap would defeat the test. The conditional matrix inequality is weaker than this worst-case estimate.

## What would count as a bridge?

1. Determine the vacuum law and the actual energy cost from the same gauge dynamics. Prove that the proposed path construction produces this law, including the joint distribution of products of local readings. Matching the support or a list of one-particle frequencies is insufficient.
2. Bound the conditional sensitivity in physical units from those dynamics, or prove the weaker integrated comparison on a limiting core. Test a single compact simple group first. Extend the argument to each group required in the problem.
3. Establish independently that the limit exists as a nontrivial relativistic quantum Yang–Mills theory with the required local curvature observables and short-distance behaviour. Use the same physical vacuum in both arguments.
4. Apply the inequality to the complete vacuum complement. If a new restriction excludes a family of states, prove it was a redundant description or that the corresponding vectors have zero norm in this very theory. A rejection by a chosen detector is not sufficient.

The core unresolved step is a scale-controlled construction of the actual vacuum map, or a weaker estimate of their cumulative effect. A representation of a probability law by random inputs does not guarantee any derivative control. Neither the overlap rule nor the action unit establishes the proposed condition today.

**Background.** The [original problem](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) provides the target. The Gaussian variance inequality follows here from the Hermite expansion. A derivative comparison is one proposed method, not an additional requirement of Yang–Mills theory.
