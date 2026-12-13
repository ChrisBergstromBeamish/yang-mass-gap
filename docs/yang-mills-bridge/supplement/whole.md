# Add the amplitudes first

The question in the geometry is simple to state. After all admissible paths have interfered, can the **surviving whole wave** carry a complete unit of action and still cost arbitrarily little energy? A calculation that first assigns independent particle energies answers a different question unless those independence assumptions are derived.

## What comes from the earlier articles?

**Whole action.** The Granularity companion and A1–A2 distinguish total action from the share in one harmonic. We use the proposed admission rule \(Q\ge\hbar\) for a surviving complete excitation. Choosing units does not prove the rule. We use it at a single common physical clock. The action assigned to one component of a joint wave can be smaller.

**Coherent addition.** In the earlier four-step plan, the cross terms inside one quadratic form are the difference between evaluating the form on the sum and adding its values on the parts. This is algebra. It does not determine a separate binding potential. The revised handoff, G04, already allows a direct proof from the complete energy.

**Additional models.** The independently normalised channels and Gaussian pair attraction of 7.3 were examples for testing a claim. The comparison with changing circuit sizes in this supplement is another model. None is a requirement in the minimum proof. The question about the complete energy survives even when no independent parts exist.

## A cancellation test

Write \(b=Vc=\sum_j c_j b_j\) for the whole wave. Suppose its action is \(Q=\|b\|^2\), and its complete energy is a positive frequency form \(E=\langle b,Wb\rangle\) on this wave. All profiles used are in its form domain. If \(W\ge\omega_0 I\) on the surviving subspace, then

\[
 A=V^*WV,\quad S=V^*V,\qquad
 c^*A c\ge\omega_0 c^*S c.
\]

In the form-domain convention the first expression is \((W^{1/2}V)^*(W^{1/2}V)\). The correct normalisation is \(c^*Sc\). Different lists giving the same wave are identified by removing \(\ker V\). Even a large negative interference term is harmless to this estimate because the same wave appears on both sides.

For two unit patterns of common frequency \(\omega\) and real overlap \(r\), take opposite coefficients \(1/\sqrt2,-1/\sqrt2\). Then \(Q=1-r\) in action units and \(E=\omega(1-r)\). Dividing by the squared coefficient norm would suggest a vanishing frequency as \(r\to1\). Dividing by the surviving action gives exactly \(\omega\). To make one complete action unit, rescale the whole wave. At \(r=1\) there is nothing left to rescale.

This example identifies an exact error one can make in the translation. It neither invalidates all conventional quantum mechanics nor excludes genuinely soft directions of the complete form. Independent orthogonal channels have \(S=I\) and can have a different physical energy. There is no reason to introduce them without evidence.

## The direct proof on the marked colour loop

For the marked loop variant of Plan v4 take the allowed nonzero mode indices \(m\in\tfrac12\mathbb Z\setminus\{0\}\) or the antiperiodic subset, with \(b_m\) the amplitude **after** addition. The proposed energy law is \(E_C=\nu_C\sum_m |m|\|b_m\|^2\), with \(\nu_C>0\) fixed in angular frequency units. Then

\[
 E_C-\tfrac12\nu_C Q_C
 =\nu_C\sum_m (|m|-\tfrac12)\|b_m\|^2\ge0,\qquad
 Q_C=\sum_m\|b_m\|^2 .
\]

Thus \(E_C\ge\hbar\nu_C/2\) when a whole unit is admitted **in this form**. A signed group reading \(J_C=\sum m\|b_m\|^2=0\) permits equal counterpropagating components. It cannot impose a positive lower bound on \(Q_C\). If only the action of the larger joint wave is quantised, the projection onto this form could be arbitrarily small. This is why a proof for one marked loop alone has limited reach.

## The colour space of Article 2.4

Here is a version that keeps every internal direction. Use the symmetric metric of Article 2.4 on \(G=SU(3)\), probability Haar measure \(dg\), the same length \(R>0\), internal wave speed \(u>0\), common time and zero frequency offset. Use generators normalised by \(\operatorname{tr}(T_aT_b)=\delta_{ab}/2\). The spectrum of \(-\sum_aD_a^2\) on matrix coefficients of the irreducible representation \((p,q)\) is

\[
 C(p,q)=(p^2+pq+q^2+3p+3q)/3 .
\]

This follows from the highest-weight rule \((\lambda,\lambda+2\rho)/2\) with fundamental weights of squared length \(2/3\) and inner product \(1/3\). The first nonconstant component has \(C=4/3\). If one additionally requires invariance under the centre acting by left multiplication, then \(p+2q=0\) modulo three. The smallest positive value becomes \(3\), attained at \((1,1)\). Indeed degree one is excluded, degree two leaves only \((1,1)\), and at degree at least three the linear term alone is at least three. The centre condition is optional and is stronger than invariance under conjugation.

Let \(b(x,g)\) be the action amplitude on a spatial slice after summing paths. Define the mean \(\bar b(x)=\int b(x,g)dg\). The complete relative variation is

\[
 D=\tfrac12\int dx\,dg\,dh\,|b(x,g)-b(x,h)|^2
 =\|b-\bar b\|^2 .
\]

All measures within the group have mass one. The quantity \(D\) compares **relative readings**. If \(g\) is a loop holonomy, conjugating \(g\) is just changing the frame. A class function such as the adjoint character is invariant under that change and still has positive \(D\). A simultaneous rotation of all axes cannot be counted as a change of state.

Consider the explicit whole-wave law \(\partial_t^2\Phi+( -c^2\nabla_x^2+u^2\mathcal K_0)\Phi=0\) with \(\mathcal K_0=-\sum_a D_a^2/R^2\). Using total positive-frequency amplitudes, its excitation energy is

\[
 E=\sum_{p,q}\int d^3k\,
 \sqrt{c^2|k|^2+(u/R)^2 C(p,q)}\,\|b_{pq}(k)\|^2.
\]

The continuous spatial term is a stated wave-law choice. It is nonnegative under the square root. Peter–Weyl orthogonality puts exactly the nonconstant components in \(D\). Consequently \(E\ge (u/R)\sqrt{C_*}\,D\), where \(C_*\) is the least nonzero allowed Casimir. For a complete nonconstant wave with zero group mean and one action unit, packets near \(k=0\) in a lowest representation approach this lower edge. This is a solution for that wave model.

## The additional constraint to test

Suppose instead that a wave can place some of its action in a mode independent of \(g\). We would then need a mechanism making that mode cost energy, or a restriction on how much of the wave it can carry. One sufficient restriction is

\[
 \boxed{D\ge\eta Q\quad\text{for some common }\eta>0.}
 \qquad E\ge\hbar\eta\,u\sqrt{C_*}/R.
\]

Here \(Q=\|b\|^2\) is the action of the whole admitted wave. The last estimate uses the energy law just proved. This criterion measures a change of profile independently of its energy. A different Hamiltonian would need its own cost inequality. The parameter \(\eta\) may be small but must apply across the entire class of excitations. It need not be fitted to any mass.

For a fixed harmonic law, a full closed linear subspace of profiles satisfies the condition precisely when the projection onto the constant component has norm strictly below one on that subspace. This follows by Pythagoras. If the subspace is invariant under projection onto the constant component, then either that component vanishes identically or a purely constant profile is allowed. In the latter case the fraction condition fails. On the unrestricted product space the coefficient independent of \(g\) can be a broad spatial wave of arbitrarily low energy. Declaring every such wave to be the vacuum would be an extra identification. A neutral gauge-invariant excitation can carry real energy.

A finite \(R\), positive \(u\) and uniform contrast are properties requiring justification. Compactness of the internal group gives no preferred value of \(u/R\). For another connected compact simple group the same argument on a fixed symmetric metric uses its own first nonconstant eigenvalue. This extends the internal calculation and leaves its relation to the quantum gauge field open.

**Sources.** Earlier Geometry articles [Granularity](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/granularity/granularity.html) and [Colour and the Strong Interaction](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/colour-and-the-strong-interaction/colour-and-the-strong-interaction.html), especially the symmetric metric and frequency calculation. See also [Nair, Eq. 9.89](https://nair.ccny.cuny.edu/Math-Phys.pdf#page=120) and [Taylor on compact group expansions](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2021/03/liegp.pdf#page=77). This calculation uses the frequency model of the working edition of Article 2.4. The marked loop is a different example.
