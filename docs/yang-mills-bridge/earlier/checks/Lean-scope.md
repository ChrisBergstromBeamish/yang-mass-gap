# What the Lean calculation establishes

The file [Gap.lean](Gap.lean) checks 20 theorems about energy bounds. The most directly useful one is an exact test for a visible mode coupled to any finite number of otherwise independent hidden modes.

## Run the file

From this directory, use a Lean installation with the specified toolchain. Only the standard library is imported.

~~~sh
lean +leanprover/lean4:v4.37.0-rc1 -j1 Gap.lean
~~~

The file compiled without warnings on Lean 4.37.0-rc1. Every theorem has a `#print axioms` command. Each lists only `propext`, `Classical.choice` and `Quot.sound`. There are no user-declared axioms or admitted proofs. Each statement is parameterised by a linearly ordered field satisfying the Lean standard library's algebraic laws. The results apply to real arithmetic through those laws. Complex numbers in the quadratic forms are represented by pairs of coordinates.

## A sharp test for several hidden modes

Suppose a visible basis vector with diagonal energy $A$ has amplitude $z$. A finite list of other basis vectors has amplitudes $t_i$ and diagonal energies $B_i$. The only off-diagonal coefficients are $c_i=u_i+iv_i$ between the visible vector and each of those other vectors. Work in a fixed orthonormal basis for the excited subspace. A specified vacuum has already been removed.

For any proposed threshold $D$ with **every $B_i>D$**, `Gap.Star.threshold_iff` proves that

$$
(A-D)|z|^2+\sum_i \big[(B_i-D)|t_i|^2+2\operatorname{Re}(\bar z c_i t_i)\big]\ \ge 0
\quad\text{for all amplitudes}
$$

holds exactly when

$$
\boxed{\sum_i\frac{u_i^2+v_i^2}{B_i-D}\ \le A-D.}
$$

The first inequality is the quadratic form of $H-DI$. The proof bounds each pair and adds the inequalities. For necessity it tests $z=1$ with $t_i=-\overline{c_i}/(B_i-D)$. The theorem treats the leaf labels as a list of indices and uses functions for their amplitudes. Use distinct indices for distinct coordinates.

For example, take $A=3$, $(B_1,B_2)=(2,3)$, $(c_1,c_2)=(1,1+i)$ and $D=1$. The cost is $1+2/2=2=A-D$. The vector $(1,-1,(-1+i)/2)$ attains the threshold after normalisation. The squared norm before normalisation is $5/2$ and the energy form is also $5/2$.

A second example shows why checking each pair separately can fail. Set $A=2$, both $B_i=1$ and both $c_i=1$. Each pair on its own is positive definite. The three-coordinate form vanishes on $(1,-1,-1)$. At $D=0$ the two costs already consume the entire budget of 2. This example concerns the specified excitation subspace. If its null vector is reclassified as a vacuum, the vacuum and gap problem must be specified afresh.

These substitutions illustrate the general theorem. They are written out here and are not additional named Lean theorems. The strict leaf inequality avoids division by zero. With just one leaf, `Gap.block_floor_iff` also covers endpoint equality and proves

$$
H\ge DI\quad\Longleftrightarrow\quad
A\ge D,\quad B\ge D,\quad (A-D)(B-D)\ge u^2+v^2.
$$

## From occupation to a finite bound with binding

A branch lists one energy per occupied quantum. Repeating a mode represents occupation by more than one quantum. A branch weight $w_r$ is the squared amplitude in a chosen diagonal basis. The theorem assumes the weights are nonnegative, sum to one, and vanish on all empty branches. Those conditions encode orthogonality to the vacuum coordinates when that basis interpretation is valid.

If every listed quantum has energy at least $d>0$, the diagonal store obeys

$$
S=\sum_r w_r\sum_{j\in r}\epsilon_{rj}\ \ge d.
$$

For each edge of a mixing graph with coefficient $u+iv$ and amplitudes $z,t$, choose diagonal allocations $a,b\ge0$ satisfying $ab\ge u^2+v^2$. Write $C$ for the sum of $a|z|^2+b|t|^2$ and $W$ for the sum of $2\operatorname{Re}(\bar z(u+iv)t)$. The block theorem implies $W\ge-C$. Let $B_{\rm rem}$ denote the signed contribution of **everything else**. Then `Gap.finite_gap` proves

$$
0\le\beta<1,\quad C-B_{\rm rem}\le\beta S
\ \Longrightarrow\
S+W+B_{\rm rem}\ge (1-\beta)d>0.
$$

The list calculation does not identify a physical Hamiltonian. An application must match both lists to the same state, include all energy terms once, and justify a common budget for all allowed states. Where each endpoint has a diagonal energy, the allocations at that endpoint can be summed before multiplying by its squared amplitude. For the special hub-and-leaf form above the coefficient test replaces the budget assumption.

## All theorem groups

| Lean names in namespace `Gap` | Scope |
| --- | --- |
| `sq`, `sq_pos`, `link_cost` | Square signs and the exact identity $g[(q+s)^2-(q-s)^2]^2=16gs^2q^2$. The physical extra link energy carries a further factor of one half in model units. |
| `clock_floor`, `variable_density` | A fixed $g>0$, a lower density $e_0>0$, and $\omega^2\ge4ge$ with $\omega\ge0$ give a positive floor if a nonnegative $\omega_0$ satisfying $\omega_0^2=4ge_0$ is supplied. For the limiting equality, allowing every positive density defeats every proposed common positive frequency floor. |
| `complete`, `block_nonneg`, `block_iff`, `block_floor_iff` | Square completion and both directions of the complex two-channel criterion, including a zero diagonal after subtracting the proposed threshold. |
| `weighted_bound`, `modes_nonneg`, `one_branch`, `bare_floor` | Finite sums, occupations, normalisation and vacuum coordinates. |
| `funded_edges`, `finite_gap` | Bounded interference and the complete finite energy under the stated allocation and remainder hypotheses. |
| `pass_to_limit` | If every approximating energy is at least $D$ and for each $\epsilon>0$ some approximant is at most $T+\epsilon$, then $T\ge D$. This is a scalar order implication. Existence of suitable approximants needs a separate argument. |
| `closing_family` | With both diagonals 1 and real coupling $1-\delta$ for $0<\delta\le1$, the exact floor is $\delta$. At $(1,-1)$ the form is $2\delta$ and the squared norm is 2. A family of individually positive blocks can lose a uniform floor. |
| `Star.one_leaf`, `Star.optimal`, `Star.threshold_iff` | Exact multi-channel test and a witness for necessity. |

## Boundary of the result

The Lean file does not prove the wave evolution, the Floquet limit, quantisation, a continuum reconstruction theorem, a complete physical state classification or the existence of a Yang–Mills Hamiltonian. It does not infer darkness from one vanishing detector reading. A hidden state coupled by the Hamiltonian must be included whenever it belongs to the physical subspace. Distinct background densities need not even be states of the same theory. The density counterexample concerns a uniform claim over the stated family.

