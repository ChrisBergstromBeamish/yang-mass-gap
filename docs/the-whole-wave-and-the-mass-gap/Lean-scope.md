# Which implications Lean checks

[Granular.lean](Granular.lean) proves a conditional bound for real-valued waves on a measure space. The local hypotheses include a Poincaré estimate. The proof derives the effect of a restoring coefficient that can vanish on part of every cube. Two further results concern quadratic forms and a separate model of overlapping profiles.

## From partial coverage to a common lower bound

Take a finite measure $\mu$ of volume $V$, for example Lebesgue measure restricted to a cube. Let $u$ be real, $a$ its mean, and $W\ge 0$ almost everywhere. Define

$$
m=\int u^2\,d\mu,\qquad F=\int (u-a)^2\,d\mu,\qquad
T=\int Wu^2\,d\mu.
$$

The structure `Patch` requires integrability of $u,u^2,Wu^2$, the identity $\int u\,d\mu=Va$, a nonnegative $G$ with $F\le PG$, and a measurable set of measure at least $\theta V$ where $W\ge w$ almost everywhere. The intended $G$ is $\int |\nabla u|^2\,d\mu$. The theorem requires positive $\theta,w,P,c$ for the final bound.

On the indicated set, $wa^2\le 2w(u-a)^2+2Wu^2$ follows by expanding $w(2u-a)^2\ge0$. Off the set the right side stays nonnegative. Integrating and using the exact variance identity gives

$$
m=F+Va^2,\qquad
\theta Va^2\le 2F+2T/w,\qquad
m\le (1+2/\theta)PG+\frac{2}{\theta w}T .
$$

Thus, with $d$ a lower bound on **squared** frequency,

$$
d=\min\left\{\frac{c^2}{(1+2/\theta)P},\,\frac{\theta w}{2}\right\}>0,
\qquad d\,m\le c^2G+T.
$$

The same $d$ applies to the sum over all patches. For a countable partition of space, take the measures to be the restrictions of volume to each piece. The global theorem integrates against their sum and allows infinite total volume. It requires integrability of $u^2$, the gradient density $D$, and $Wu^2$ for that sum. The caller identifies the sum with the physical volume measure, verifies $D=|\nabla u|^2$, and proves the Poincaré hypothesis with one common constant for every test field and patch. The partition is a way of estimating integrals. It imposes no discrete spatial dynamics.

## What changes for several components?

For a family of quadratic forms $Q_x$, assume the parallelogram identity, $0\le Q_x(y)\le M\|y\|^2$ almost everywhere for every $y$, and $\int Q_x(y)\,d\mu\ge\alpha V\|y\|^2$ for every constant $y$, with $\alpha>0$. Take a vector field $v$ with mean $z$. The parallelogram identity applied to $v$ and $v-z$ gives

$$
Q_x(z)\le 2Q_x(v)+2M\|v-z\|^2.
$$

With the vector variance identity and Poincaré bound supplied, the resulting estimate is

$$
\int\|v\|^2\,d\mu\le (1+2M/\alpha)PG+\frac{2}{\alpha}\int Q_x(v)\,d\mu .
$$

For $Q_x(y)=y^\top W(x)y$, this argument requires no common eigenbasis. Lean treats the forms through their stated laws. It does not derive those laws from a particular matrix field.

## Index of checked results

| Theorems in `Granular` | Conclusion |
| --- | --- |
| `variance`, `trapped_mean` | The exact scalar variance identity and the integrated estimate on the trapped set. |
| `variance_bound`, `patch_bound` | The common algebraic implication and its scalar specialization. |
| `floor_pos`, `patch_floor` | Positivity of $d$ and the local energy inequality. |
| `finite_floor`, `summable_floor`, `global_floor` | The same inequality for finite sums, summable families, and the full integral with respect to a countable sum of measures. |
| `quantum_floor` | For $m>0$, $dm\le q=\omega^2m$, $\omega\ge0$ and integer $n\ge1$, one gets $n\hbar\omega\ge\hbar\sqrt d>0$ when $\hbar>0$. |
| `packet_floor` | A nonnegative action density $A$ with $\int A\ge\hbar$ gives $\int\omega A\ge\hbar\sqrt d$ if $\omega\ge\sqrt d$ almost everywhere on $\{A>0\}$. Individual shares may be arbitrarily small. |
| `quadratic_patch` | The several-component estimate above. |
| `overlap_floor` | For $E,J>0$ and $s\ge0$, the closed-circuit model satisfies the pointwise inequality $\frac23\min(4E,J)\le4E/(1+4s)+J(1-e^{-s})$. The analytic localization inequality and operator construction are separate arguments. |

These statements supply conditional bounds. A proof for a gauge theory would have to construct its physical Hamiltonian, justify the estimates on its full excitation space and control the interactions and limits. The action rule itself is an assumption.

## Reproduce the check

Use Lean `v4.37.0-rc1` and Mathlib `v4.37.0-rc1` at commit `31ce06eaadf4a200c0e1407c5f10953cf606b8f8`. From the root of an existing Lake project with these dependencies and their compiled files available, run the following with the path to the source file.

~~~sh
lake env lean -j2 Granular.lean
~~~

The recorded check used the matching prebuilt Mathlib dependencies on `LEAN_PATH` with `lean +leanprover/lean4:v4.37.0-rc1 -j2 Granular.lean`. All 13 theorem checks completed without warnings or errors. Each `#print axioms` report listed only `propext`, `Classical.choice` and `Quot.sound`. There are no added axioms or admitted proofs.

