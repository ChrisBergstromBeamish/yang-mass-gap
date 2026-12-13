# The energy of the cheapest closed colour wave

One comparison can change when we relabel either endpoint. A circuit can carry an observable change even after every relabelling cancels. What energy does that cancellation force?

**Answer for a specified geometry.** If the vacuum samples independent uniform link comparisons and the energy sums their squared rotation derivatives, the first physical energy on a finite graph is exactly the first internal rotation energy times the cost of the cheapest circuit. With the same vacuum and the same energy for each old wave under refinement, admitting every rectangular grid on even one small square drives this threshold to zero. For strictly positive link costs the resulting spectrum fills \([0,\infty)\).

The calculation separates three decisions. A rule for comparing amplitudes gives the products along paths. A vacuum gives the inner product of waves of those comparisons. A time generator assigns their energy. The first decision alone fixes neither of the other two.

## 1. What counts as a complete wave?

Let \(G\) be a compact connected simple Lie group with a bi-invariant Riemannian metric. Choose one orientation of every edge of a finite graph \(\Gamma\). A link comparison \(U_e\in G\) takes amplitudes from the tail to the head. Use \(U_e^{-1}\) for the reverse comparison. Changing frames at the vertices acts by

\[
 U_e\longmapsto g_{\mathrm{head}(e)}U_e g_{\mathrm{tail}(e)}^{-1}.
\]

An ordered path product therefore loses every interior change of frame. For a closed path only conjugation remains. The trace in any representation is unchanged. This compares paths without requiring a particle to make the trip.

Take all square-integrable functions invariant under the vertex changes, with the product of normalised Haar probabilities as measure. Denote this space by \(\mathcal H_\Gamma\) and the constant unit vector by \(\Omega=1\). A wave is one function of all comparisons together. We impose no independent particle count on the links. The invariance is joint, and includes functions coupling several circuits at junctions.

**Energy premise.** In fixed physical units choose finite weights \(\kappa_e\ge0\), independent of orientation. Let

\[
 H_\Gamma=\sum_e\kappa_e(-\Delta_e),\qquad
 \mathcal E_\Gamma(f)=\sum_e\kappa_e
       \int|\nabla_e f|^2\,dU .
\]

Here \(-\Delta_e\) is the positive group Laplacian on that comparison. This is the pure electric form, with no magnetic multiplication term. The Haar law is the actual vacuum probability in this model. Merely choosing Haar measure as a reference measure for a different ground-state wave function would give a different problem.

## 2. The sharp threshold on any finite graph

Let \(C_R\) be the eigenvalue of \(-\Delta_G\) on the matrix entries of an irreducible unitary representation \(R\). The Laplacian acts by a scalar there by bi-invariance. Set \(C_*=\min_{R\ne{\bf1}}C_R>0\). Compactness gives a discrete Laplace spectrum, connectedness leaves only constants at zero, and the Peter–Weyl decomposition supplies the matrix entries.

For each simple circuit \(C\) in the underlying unoriented graph put \(w(C)=\sum_{e\in C}\kappa_e\). A self-loop counts once, and two distinct parallel edges can form a circuit. Traversing one edge forth and back is excluded. If a circuit exists then

\[
 \boxed{\displaystyle
 \inf\sigma(H_\Gamma|_{\Omega^\perp})
       =C_*\min_C w(C).}
\]

If there is no circuit the invariant space consists only of constants. A zero-cost circuit gives another zero-energy vector, in which case the displayed infimum measures failure of vacuum uniqueness.

**Lower bound.** Apply Peter–Weyl separately on each link. Each choice of edge representations \((R_e)\) gives a finite-dimensional block, with a representation space at one endpoint of each edge and its dual at the other. The vertex averages project onto invariant tensors in these factors. They preserve the block. On the whole block the energy is

\[
 \sum_e \kappa_e C_{R_e}.
\]

These mutually orthogonal blocks are complete. The self-adjoint operator is their diagonal sum with the usual square-summability condition on the energy times each component. Finite sums form a core.

Call an edge active when \(R_e\) is nontrivial. A vertex with just one active end would require a fixed vector in a nontrivial irreducible representation or its dual. There is none. Consequently a nonempty active subgraph supporting an invariant vector has minimum degree at least two after isolated vertices are removed. Following a path in a finite such graph forces a circuit. Its cost times \(C_*\) bounds the entire block energy from below. The block with no active edges consists of the vacuum. This accounts for all allowed joint cancellations, including branching.

**Attainment.** For a simple circuit take \(f_C=\chi_R(U_C)\) with \(\chi_R=\operatorname{tr}R\) and \(R\) nontrivial irreducible. The product \(U_C\) is Haar since at least one independent link occurs just once. Character orthogonality gives

\[
 \langle1,f_C\rangle=0,\qquad
 \|f_C\|^2=1,\qquad H_\Gamma f_C=C_R w(C) f_C .
\]

The last equality holds because, with the other links fixed, inversion and left or right translation preserve the Laplacian. Take a cheapest circuit and an irrep attaining \(C_*\). The trace here is unnormalised. A reducible trace need not be an eigenfunction.

**Example.** For \(SU(2)\) with the unit round three-sphere metric the eigenvalues are \(\ell(\ell+2)\), \(\ell=0,1,\ldots\), obtained by restricting harmonic homogeneous polynomials in four real coordinates. The fundamental matrix entries are linear, so \(C_*=3\). A uniform square grid with shortest circuit of four edges has exact threshold \(12\kappa\). With a metric in which the generators \(-i\sigma_a/2\) are unit length the sphere has radius two and all these eigenvalues are divided by four. The time coefficient must be converted with the metric.

## 3. What must happen when a link is divided?

Represent the old comparison by the ordered product of its new sublinks. Distinct old edges use disjoint sets of sublinks. Ignore additional edges. Pullback \(I\) of an old function is an isometry because these products are again independent Haar variables. Vertex relabellings at the inserted points cancel, so invariant waves stay invariant.

An extra assumption identifies this with the **same physical wave at the same energy**,

\[
 \mathcal E_{\rm fine}(If)=\mathcal E_{\rm old}(f).
\]

For a single old edge \(e=e_n\cdots e_1\), differentiation in any one child sees the old group variable through fixed left and right translations. Its squared gradient therefore equals the pulled-back old squared gradient. Each child contributes a full copy. Thus the fine coefficient seen by an old derivative is

\[
 \sum_{j=1}^n\kappa_{e_j}.
\]

Equality to \(\kappa_e\) is sufficient for consistency and necessary if one compares all link functions. For invariant functions alone, circuit costs must agree by the character calculation. On an interior grid edge shared by two adjacent faces its weight is recovered from half the sum of the two face costs minus half the cost of their union's exterior boundary. This also recovers the total cost of subdividing that edge. A bridge in a tree cannot be tested this way.

In a uniform square refinement by a factor \(n\), preserving just one old square already requires \(4n\kappa_{\rm fine}=4\kappa_{\rm old}\). The smallest new square therefore has energy \(4C_*\kappa_{\rm old}/n\). Keeping a fixed cost per link instead would multiply the energy of that very same old square by \(n\). Dividing edges alone need not create a cheaper circuit. Adding the new transverse comparisons is essential.

## 4. Can unequal costs save the threshold?

**Theorem.** Suppose the graph family includes every finite rectangular grid in a fixed planar square, admits their common refinements and uses the preceding isometries. Allow arbitrary finite nonnegative weights on each grid. Require consistency of the energy only on invariant waves. Then the infimum of the circuit costs is zero.

**Proof.** Rescale the square to \([0,1]^2\). For each \(0<y<1\) take the circuit bounding \([0,1]\times[0,y]\). Its finite cost bounds the total cost of the horizontal line across the square at height \(y\) on every refinement containing this circuit, since all weights are nonnegative. Similarly the circuit bounding \([0,x]\times[0,1]\) bounds the cost of the full vertical line at \(x\).

There are uncountably many heights. For some finite integer \(M\), infinitely many of the horizontal circuits have cost at most \(M\), since countably many finite sets cannot cover the interval. Increase \(M\) if needed to have the same property for the vertical circuits. Choose \(N\) such lines in each direction. Include the square boundary in their common grid. The \((N-1)^2\) cells between the chosen lines have total perimeter cost at most \(4NM\). Each line costs at most \(M\) and each segment occurs at most twice. Thus one cell has

\[
 w(C)\le \frac{4NM}{(N-1)^2}\longrightarrow0 .
\]

No uniformity, regularity of the weights or translation symmetry entered this estimate. It can be repeated inside any smaller square. On a restricted countable family, the same proof works if arbitrarily many lines in both directions have such a common bound. The uncountability argument alone would not establish that additional property there.

### Which spectrum did we compute?

Complete the union of the graph Hilbert spaces using exactly the pullback isometries. Every invariant Peter–Weyl block embeds in a single fine representation block. Each subdivided path multiplies matrices of the old representation, using duals for reversed orientations. Unused edges carry the trivial representation. Hence an old eigenvector from that block stays an eigenvector. Consistency of its quadratic form fixes the same eigenvalue. In a common refinement distinct energies are orthogonal. These eigenvectors span densely, so closing their diagonal action gives a nonnegative self-adjoint Hamiltonian. If every edge weight is strictly positive the constant remains the unique vacuum. Each small circuit gives an actual unit vector in this one Hilbert space.

**In fact the spectrum on the vacuum complement is \([0,\infty)\) for strictly positive weights.** Choose circuit costs \(w_j>0\) tending to zero. Take a nonzero highest weight \(\lambda\) of a genuine irrep of \(G\). The tensor power of its highest vector gives a summand of highest weight \(n\lambda\) in the \(n\)-fold tensor power. This uses only representations of \(G\) itself, even when \(G\) is a quotient of its simply connected cover. With the inner product dual to the chosen metric the Casimir formula gives

\[
 C_{n\lambda}=\langle n\lambda,n\lambda+2\varrho\rangle
 =A n^2+B n,\qquad A>0,
\]

where \(\varrho\) is the half sum of positive roots. For any target \(E>0\), choose positive integers \(n_j\) nearest to \(\sqrt{E/(Aw_j)}\) for all large \(j\). The circuit characters have energies \(w_j C_{n_j\lambda}\to E\). The fixed representation already gives limit zero. Closedness of the spectrum and nonnegativity prove the claim. This describes the set of spectral values. A dense span of eigenvectors does not require every limit value to be an eigenvalue.

## 5. A second test independent of energy

Suppose the family includes parallel translates of a planar circuit in three spatial dimensions, with translations acting by moving the circuit. Translate it normally by any nonzero distance \(s\). The two circuits use disjoint independent links. Their centred unit characters are orthogonal, so

\[
 \|T(s)f_C-f_C\|^2=2 \qquad(s\ne0).
\]

The action on these states fails strong continuity at zero. No choice of Hamiltonian coefficients repairs this feature of the vacuum and the sharp path observables. A relativistic theory with continuous spacetime translations cannot retain all these identifications.

## What this diagnoses

The finite energy floor comes from two ingredients acting together. A nonconstant rotation mode costs at least \(C_*\) in internal units, and cancellation requires at least one circuit. To convert this to physical energy one must still bound the cost of that circuit. Here exact preservation of old energies makes arbitrarily cheap new circuits unavoidable.

This conclusion applies to the stated joint assumptions. In a regulator limit for Yang–Mills, product Haar can be a reference measure while the vacuum correlations come from a nonconstant wave function. Effective energies can contain couplings between different derivatives. A renormalised observable need not be the unchanged product along a sharp path. Small regulator loops can disappear from the physical Hilbert space. Our proof keeps them as unit vectors by an explicit isometric identification. It does not provide low-energy states of an independently reconstructed Yang–Mills theory.

## Mathematical background

- [J. Baez, *Spin Network States in Gauge Theory*, Lemmas 3 and 4](https://arxiv.org/pdf/gr-qc/9411007) gives the invariant representation decomposition and graph embeddings.
- [A. Ashtekar and J. Lewandowski, *Differential Geometry on the Space of Connections via Graphs and Projective Limits*, §6.1, Theorem 5 and equations (90)–(95)](https://arxiv.org/pdf/hep-th/9412073#page=44) develop the compatible weighted Laplacians. The graph construction is used here as a model for testing a proposed energy law.
- [*Stability of Compact Symmetric Spaces*, equations (15)–(16)](https://link.springer.com/article/10.1007/s12220-021-00838-3) recalls the highest-weight Casimir formula and Cartan products. The circuit minimum and rectangular counting argument above are derived directly.
