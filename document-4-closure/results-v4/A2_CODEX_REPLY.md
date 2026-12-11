**A2 verdict — (E-W) holds on a named premise.** All seven selected internal Forms give nonnegative energy on admitted data. The missing step is to identify the complete amount of a whole with the readings of its own total waves and its \(M^3+M^1\) entry. S-3 determines every cross term inside each quadratic reading. The amount-of-energy page leaves the assignment of those readings to a whole **UNTRACED**. Once that assignment is established, the exact remaining condition is that the sum of the non-colour entries is nonnegative.

### 1. \(B\) on file

The setup in the task is “\(E[W] \ge E_C[w_C(W)]\), where \(w_C(W)\) is W's colour wave, the sum of its shares' colour waves.” Below, \(D=E[W]\) is the whole’s amount, with every entry expressed in the same observer’s units.

The amount-of-energy page gives these definitions verbatim.

> A whole's rest energy is  
> E 0 = Σ a e a + B, B the binding, at its sign  
> (DEFINITION, DEF Part 8 row 1, on A3.1).

> Binding B | The potential energy of a whole, one entry at its sign; E 0 = Σe + B. | DEF Part 8 row 1; signed_binding |

Its premise table gives the labels verbatim.

> A3.1: every form of energy added in once; the complete amount the same at every moment | AXIOM | the total is the same for every division | no complete amount to read |

> A potential energy, the binding included, is one more entry at its sign | DEFINITION (BIND-ENTRY) | E 0 = Σe + B with B signed; one b for every D | the stores' sum alone, which the v0.6 entry writes |

> Which local energies are one whole's distinct stores (the ownership map) | UNTRACED (DEF IN1b) | the a of Σ a e a named for a given whole | the total stands; its division into stores is not yet understood |

Thus, for supplied \(D\) and supplied store energies \(e_s\), the unique binding is \(B=D-\sum_s e_s\). This is **DERIVED** by subtraction and is the content of `signed_binding`, listed as **PROVED, REVIEW PENDING**. Section 3.2 also records an earlier stores-only formula in `SECONDARY_AXIOMS_v0.6.md` and explicitly chooses DEF Part 8 row 1 for this page. The earlier formula cannot supply the missing ownership derivation. (`idx_attr_amount_of_energy.txt`, §§3.2, 5, 6 and 7.3 n1.)

### 2. S-3 — the reading of any finite family of shares

Fix any internal space \(a\), at any event, and write a wave datum as \(u=(\phi,p)\), where \(p=\partial_{\tau_a}\phi\). The frozen slot reads **one datum**:
\[
Q_a(u)=F_a.\mathrm{energy}(\phi,p).
\]
Its two arguments are the profile and its velocity. Substituting the profiles of two different shares in those two slots would give the wrong cross term. (`lean_FreezeGeoDefs.lean`, `InternalForm.energy`, lines 190–195.)

For a quadratic reading on its real vector space of data, the symmetric bilinear pairing is recovered from the Form’s **own energy**:
\[
 b_a(u,v)=\frac{Q_a(u+v)-Q_a(u)-Q_a(v)}{2}.
\]
In particular, for \(u=(\phi,p)\) and \(v=(\psi,q)\), the frozen quadratic energy gives
\[
 b_a(u,v)=\frac{\kappa_a}{2}
 \left[
   \operatorname{Re}\!\int_{K_a}\langle p(y),q(y)\rangle\,d\mu_a(y)
   +\left(\frac{d_a}{r_a}\right)^2
      \operatorname{Re}\mathfrak q_a(\phi,\psi)
 \right].
\]
Here \(\kappa_a,d_a,r_a\) are `coeff`, `speed`, `size`, and \(\mathfrak q_a\) is `grad`. On admitted profiles where the gradient pairing is additive, with square-integrable velocities, expansion of `energy_eq` gives the formula: the two mixed kinetic terms are conjugates, as are the two mixed gradient terms. Their sums are twice their real parts. This covers real and complex Forms. In the frozen interface `grad_conj` is a structure field and `IsSpectral.grad_add` states the needed additivity on admitted profiles. Mode completeness is unnecessary. (`lean_FreezeGeoDefs.lean`, lines 206–220, 236–241 and 256–267.)

**Proof of S-3.** Let \(I\) be any finite share index and \(u_i\) the data on this space. By blockwise addition, the whole has datum \(\sum_i u_i\). Bilinearity in the first argument, then in the second, gives
\[
\begin{aligned}
 Q_a\!\left(\sum_{i\in I}u_i\right)
 &=b_a\!\left(\sum_i u_i,\sum_j u_j\right)\\
 &=\sum_i\sum_j b_a(u_i,u_j)\\
 &=\sum_i Q_a(u_i)
   +\sum_i\sum_{\substack{j\in I\\j\ne i}}b_a(u_i,u_j).
\end{aligned}
\]
The last sum uses **ordered pairs**. An unordered pair contributes \(2b_a(u_i,u_j)\). For \(N\) equal shares the same identity gives \(Q_a(Nu)=N^2Q_a(u)\), with total cross contribution \(N(N-1)Q_a(u)\). The empty sum is covered as well.

This proves the general identity in card `whole_reading_parts_plus_overlap`. The card labels blockwise addition **DEFINITION** (`PARTS-ADD`) and the physical Form selections **UNTRACED**. The finite-sum identity itself is **DERIVED**. `idx_unify_strong.txt` identifies `QuadraticMap.map_sum` as the existing library route. (`idx_force_strong_overlap.txt`, §§3.3, 4.3 and Appendix C; `idx_unify_strong.txt`, §4.2.)

### 3. Exactly when \(B\) equals the cross terms

Keep the file’s store sum \(S=\sum_s e_s\) distinct from the quantities S-3 computes. Define
\[
 P=\sum_a\sum_i Q_a(u_{ai}),\qquad
 X=\sum_a\sum_i\sum_{j\ne i} b_a(u_{ai},u_{aj}),\qquad
 e_a^W=Q_a\!\left(\sum_i u_{ai}\right).
\]
Here \(a\) runs over the internal spaces. Write \(U\) for the proposed \(M^3+M^1\) entry of the whole, counted once. This notation leaves its definition and sign to their holder.

S-3 gives \(\sum_a e_a^W=P+X\). The energy page gives \(D=S+B\). Subtracting yields the exact test
\[
 \boxed{\quad D-\left(U+\sum_a e_a^W\right)
       =\bigl[S-(U+P)\bigr]+(B-X).\quad}                       \tag{1}
\]
Consequently, **if the file’s store sum is traced to \(S=U+P\)**, then
\[
 \boxed{\quad B=X\quad\Longleftrightarrow\quad
              D=U+\sum_a e_a^W.\quad}                           \tag{2}
\]
Equation (2) identifies precisely where double counting would occur. Once an entry is evaluated on the whole wave, it already includes that space’s cross terms. If the external entry is itself resolved into shares, its own difference \(U(W)-\sum_i U_i\) must also be accounted for in that choice of baseline. S-3 computes this difference for the external block only if a quadratic external energy is supplied.

| Premise or law | Label and what it carries |
|---|---|
| A3.1 and BIND-ENTRY | **AXIOM** and **DEFINITION**. Every energy enters once at its sign. They give \(D=S+B\). |
| The approved “+” | **DEFINITION**. No structure field joins Forms or joins a Form to \(M^3+M^1\). It supplies neither a mixed energy pairing nor an equation evaluating \(D\). `lean_FreezeGeoDefs.lean`, lines 37–40. |
| Conservation in msg_925 | **HINT**, msg_925: “Energy is always conserved. It can't be released.” Conservation constrains the complete amount through time. The value of \(B\) for specified wave data requires the store assignment in (1). |
| GRN-T14 | The tensor and admission condition introduce “No separately counted reservoir” in the spin-packet construction. Its source-accounting relation is labelled **IMPORT** at GRN-A12, with the isolated packet’s free internal energy as its domain. It is not a premise of (1) or (2). `bridge_granularity.txt`, GRN-A12, GRN-T14 and §18. |
| Ownership of the stores and binding | **UNTRACED**, DEF IN1b. This is the physical identification needed to read (2) as the accounting of an actual whole. `idx_attr_amount_of_energy.txt`, §§3.2 and 7.3 n1. |

**Does a page put energy outside the entries?** The energy page explicitly puts a signed potential-energy term outside its *store sum*, as an entry of the complete amount. It gives no derivation placing that term in a separate physical store outside the internal and external blocks. Route R1 also lists an overlap energy as an entry, and expressly labels its value as a function of the overlap `GAP OVERLAP-ENERGY`. Neither passage establishes an additional reservoir. (`idx_attr_amount_of_energy.txt`, §§3.2 and 6; `idx_force_strong_overlap.txt`, §3.6, R1.)

**Does T-30 block the calculation?** S-3 and equations (1)–(2) are identities of readings. They require no physical definition of “the overlap.” T-30 is needed to identify a quantity as the physical overlap. Route R1 would additionally need its energy as a function of that quantity. A direct derivation of the store assignment and (2) from the whole’s Geometry could settle the energy question without using R1. (`idx_force_strong_overlap.txt`, §§3.3, 3.6 and 7.3 NU-2; `idx_unify_strong.txt`, §6, “The overlap”.)

**STOP: identifying the file’s \(B\) with \(X\) from separation of the spaces alone, because separation supplies no equation for \(S\) or \(D\).** The arbitrary \(D\) in `signed_binding` also supplies no physical whole that violates (E-W).

### 4. The signs, the bound and exact cancellation

For a frozen quadratic Form and any admitted \(\phi\), its definition gives
\[
 F.\mathrm{energy}(\phi,p)=
 \frac{\kappa}{2}
 \left[\int_K\|p(y)\|^2\,d\mu(y)
       +\left(\frac d r\right)^2\operatorname{Re}\mathfrak q(\phi,\phi)\right]\ge0 .
\]
The integral is nonnegative, `grad_nonneg` gives the second sign, and `coeff_pos` gives \(\kappa>0\). The admitted profiles form a submodule, so the same proof applies to the whole’s summed profile. It requires no sign on an individual cross term. (`lean_FreezeGeoDefs.lean`, lines 190–195, 215–241.)

| Entry | Sign and carrier |
|---|---|
| Electric \(K_Q\), flavour \(K_F\) | **DERIVED \(\ge0\)** on the selected interval Forms. `intervalForm`, `formQ`, `formF`. |
| Spin \(K_S\) | **DERIVED \(\ge0\)** on the selected complex sphere Form. `sphereForm.grad_nonneg` and `energy_eq` suffice. |
| Colour \(K_C\) | **DERIVED \(\ge0\)** on the selected twisted circle. The sharper cone gives \(E_C\ge\nu_C|J_C|\) and \(E_C=0\) exactly for zero datum. `idx_space_colour.txt`, §§3.3, 3.6. |
| Inertia \(K_I\), gravitational coupling \(K_G\), charge coupling \(K_E\) | **DERIVED \(\ge0\)** on their selected circle Forms. `formI`, `formG`, `formE`; `formG` includes its stated \(F_G(x)>0\). |
| External \(M^3+M^1\) entry \(U\) | **NOT YET SHOWN** for arbitrary wholes and volumes. The frozen `Geometry.Ext` supplies an additive state, profile and density. It has no external energy functional or sign field. The moving-part condition \(C\lVert P_0\rVert\le H_0\) in the light calculation is a hypothesis for that class. `lean_FreezeGeoDefs.lean`, lines 627–639, 663–667; `idx_attr_amount_of_energy.txt`, §3.8(b–c). |

The seven signs follow from the definitions of the selected Forms, listed together in `form7` at lines 890–899. Their selection as physical Forms is **UNTRACED**. The broader `InternalForm.energy` slot by itself imposes no sign.

On the named whole-energy premise \(D=U+\sum_a e_a^W\), subtract the colour entry:
\[
 \boxed{\quad E_C[w_C(W)]\le D
 \quad\Longleftrightarrow\quad
 0\le U+\sum_{a\ne C}e_a^W.\quad}                              \tag{3}
\]
Thus \(U\ge0\) suffices given the six other internal signs. The right side of (3) is the exact, weaker sign condition. These identities hold for any finite number of shares, at every \(f>0\) and for any volume for which the entries are supplied in common units. A common positive clock conversion preserves the inequality. No external volume measure was chosen to obtain it.

For a nonzero whole colour wave in the closing class specified in the task, the supplied colour result and the zero-datum criterion give
\[
                 D\ \ge\ E_C[w_C(W)]\ \ge\ \nu_C\hbar/2
\]
under (E-W), with the frequency and energies read on the same clock.

**Exact cancellation.** If \(w_C(W)=0\), then \(E_C[w_C(W)]=0\), and (E-W) gives exactly \(E[W]\ge0\).

### 5. Verdict and exact missing statement

**(E-W) holds on a named premise.** **AXIOM** A3.1 and **DEFINITION** BIND-ENTRY give \(D=S+B\). **DEFINITION** PARTS-ADD and the **UNTRACED** selections of quadratic Forms give the **DERIVED** S-3 identity and the seven internal signs. **NOT YET SHOWN** is the ownership statement \(D=U+\sum_a Q_a(\sum_i u_{ai})\) for every whole, clock and volume. To identify the file’s binding as the cross terms also requires tracing its baseline to \(S=U+P\); equation (2) then gives \(B=X\). Once ownership is supplied, the exact sign needed is (3). Even without ownership, the file’s signed definition gives the precise alternative test \(B\ge E_C[w_C(W)]-S\). No supplied physical member violates the bound. **OBSERVED** inputs and load-bearing **IMPORT** premises for the A2 algebra: none.

### 6. Lean statements

These are statement-only signatures. `t : X` can range over all tuples of a whole with its share data, a positive observer clock and an external volume. Thus the entry functions may vary with every one of those arguments. In the accounting signatures, `entry t a` denotes \(Q_a(\sum_i u_{ai})\), `parts t a` the diagonal sum, and `cross t a` the ordered off-diagonal sum from S-3.

```lean
open MeasureTheory
open scoped BigOperators

namespace A2

/-- DERIVED, S-3. `s` is any finite share set.
    DEFINITION of the quadratic reading: `hSymm` and `hDiag`.
    PARTS-ADD is represented by the sum of the supplied data. -/
theorem whole_reading_parts_plus_overlap
    {I V : Type*} [DecidableEq I] [AddCommGroup V] [Module ℝ V]
    (s : Finset I) (u : I → V) (Q : V → ℝ)
    (b : LinearMap.BilinForm ℝ V)
    (hSymm : ∀ x y, b x y = b y x)
    (hDiag : ∀ x, Q x = b x x) :
    Q (∑ i ∈ s, u i) =
        (∑ i ∈ s, Q (u i)) +
        ∑ i ∈ s, ∑ j ∈ s.erase i, b (u i) (u j) ∧
    (∀ x y, b x y = (Q (x + y) - Q x - Q y) / 2) ∧
    (∀ x, Q (s.card • x) = (s.card : ℝ)^2 * Q x) := by
  sorry

section Forms
variable {𝕜 K V : Type} [RCLike 𝕜] [MeasurableSpace K]
  [NormedAddCommGroup V] [InnerProductSpace 𝕜 V] [FiniteDimensional 𝕜 V]

/-- DERIVED, S-3 for the frozen energy itself.
    DEFINITION: `hAdm` is admission of the profiles, `hVel` is the L²
    domain for velocities, and `hAdd` is the admitted gradient additivity
    stated in IsSpectral.grad_add. QUAD as a physical selection is UNTRACED. -/
theorem form_energy_sum
    (F : FreezeGeoDefs.QuadraticForm 𝕜 K V)
    {I : Type*} [DecidableEq I] (s : Finset I)
    (φ p : I → K → V)
    (hAdm : ∀ i ∈ s, φ i ∈ F.admitted)
    (hVel : ∀ i ∈ s, MemLp (p i) 2 F.μ)
    (hAdd : ∀ x ∈ F.admitted, ∀ y ∈ F.admitted, ∀ z ∈ F.admitted,
      F.grad (x + y) z = F.grad x z + F.grad y z) :
    F.energy (∑ i ∈ s, φ i) (∑ i ∈ s, p i) =
      (∑ i ∈ s, F.energy (φ i) (p i)) +
      ∑ i ∈ s, ∑ j ∈ s.erase i,
        F.coeff / 2 *
          (RCLike.re (F.toInternalForm.pair (p i) (p j)) +
           (F.speed / F.size)^2 * RCLike.re (F.grad (φ i) (φ j))) := by
  sorry

/-- DERIVED from energy_eq, coeff_pos and grad_nonneg.
    DEFINITION: `hAdm` is the Form's admitted-profile condition.
    The seven physical selections are UNTRACED. -/
theorem form_energy_nonneg
    (F : FreezeGeoDefs.QuadraticForm 𝕜 K V)
    (φ p : K → V) (hAdm : φ ∈ F.admitted) :
    0 ≤ F.energy φ p := by
  sorry
end Forms

section Accounting
variable {X A : Type*} [Fintype A] [DecidableEq A]

/-- DERIVED, equations (1) and (2), and the signed-binding test.
    DEFINITION BIND-ENTRY on AXIOM A3.1: `hFile`.
    DERIVED S-3: `hS3`. The antecedent `hBase` is the UNTRACED
    DEF IN1b identification of the file's store sum for this decomposition. -/
theorem binding_account
    (c : A) (D S B U : X → ℝ) (entry parts cross : X → A → ℝ)
    (hFile : ∀ t, D t = S t + B t)
    (hS3 : ∀ t a, entry t a = parts t a + cross t a) :
    ∀ t,
      (D t - (U t + ∑ a, entry t a) =
        (S t - (U t + ∑ a, parts t a)) + (B t - ∑ a, cross t a)) ∧
      (∀ (_hBase : S t = U t + ∑ a, parts t a),
        (B t = ∑ a, cross t a) ↔ (D t = U t + ∑ a, entry t a)) ∧
      (entry t c ≤ D t ↔ entry t c - S t ≤ B t) := by
  sorry

/-- DERIVED, equation (3) and its entrywise sufficient condition.
    NOT YET SHOWN: `hOwn`, physical ownership of these total-wave entries.
    NOT YET SHOWN in general: `hExt`, the external sign.
    DERIVED on the seven selected Forms: `hOther`, the other internal signs. -/
theorem whole_energy_ge_entry
    (c : A) (D U : X → ℝ) (entry : X → A → ℝ)
    (hOwn : ∀ t, D t = U t + ∑ a, entry t a) :
    ∀ t,
      (entry t c ≤ D t ↔
        0 ≤ U t + ∑ a ∈ Finset.univ.erase c, entry t a) ∧
      (∀ (_hExt : 0 ≤ U t)
         (_hOther : ∀ a, a ≠ c → 0 ≤ entry t a), entry t c ≤ D t) := by
  sorry
end Accounting

/-- DERIVED consequences for the whole's own colour datum.
    `hEW`: conditional DERIVED bound from whole_energy_ge_entry.
    `hZero`: DERIVED zero-datum criterion of colour_wave_cone.
    `hFloor`: the supplied upstream result on the specified closing class.
    `ν t` and `D t` are in the same clock's units. -/
theorem colour_consequences
    {X V : Type*} [Zero V] (w : X → V) (E : X → V → ℝ)
    (D ν : X → ℝ) (ℏ : ℝ) (Closes : X → Prop)
    (hEW : ∀ t, E t (w t) ≤ D t)
    (hZero : ∀ t, E t (w t) = 0 ↔ w t = 0)
    (hFloor : ∀ t, Closes t →
      E t (w t) = 0 ∨ ν t * ℏ / 2 ≤ E t (w t)) :
    ∀ t, (w t = 0 → E t (w t) = 0 ∧ 0 ≤ D t) ∧
         (Closes t → w t ≠ 0 → ν t * ℏ / 2 ≤ D t) := by
  sorry

end A2
```

### 7. What is not yet understood

| Gap and holder | What depends on it | Current result | What would close it |
|---|---|---|---|
| **Ownership of the whole’s energy.** `idx_attr_amount_of_energy.txt`, §3.2, DEF IN1b, and §7.3 n1. | The physical equality \(D=U+\sum_a e_a^W\), and the identification of the page’s \(B\). | Equations (1) and (2) give the exact accounting test for every share family. | Derive from the whole’s pattern which readings constitute \(S\), and show their signed total counts the external and total-wave energies once. |
| **External energy and its sign.** `lean_FreezeGeoDefs.lean`, `Geometry.Ext`, lines 627–639, and `volumeSq`, lines 663–669; `idx_attr_amount_of_energy.txt`, §3.8. | The passage from whole-energy equality to (E-W) for every whole and volume. | All six other internal entries are nonnegative. The necessary and sufficient remainder sign is (3). | Identify the external energy reading on that class and derive (3)’s remainder sign. A derivation of \(U\ge0\) suffices. |
| **Physical overlap and its energy.** `idx_force_strong_overlap.txt`, §§3.3, 3.6 and 7.3 NU-2; `idx_unify_strong.txt`, §6, citing `FIELDS.md` T-30. | Identifying the physical overlap or taking route R1 from overlap to energy. | The cross terms of every specified quadratic reading are already fixed by S-3. | Define the physical overlap on its stated domain and, for R1, derive its energy from the wave data. |

The named `physics/` directories, `FIELDS.md`, Lean project roots and both word checkers were absent from the workspace. `rg` was unavailable, so I inspected the seven workspace files with PowerShell. The Lean signatures were not compiled and the word checkers were not run.