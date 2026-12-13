# Additional formal checks

The pinned toolchain is Lean 4.37.0-rc1 with Std. In addition to the twenty reports for Gap.lean described in Lean-scope.md, the new section has nine verified statements.

## Overlap.lean

- squared_mismatch computes the difference of the two neighbouring squared readings.
- stiffness and graph_stiffness compute the symmetric second difference under a common shift, first per link and then for an arbitrary finite list. The code uses twice the physical link energy in model units.
- positive_shift proves the contrast between a quiet uniform and an alternating initial configuration for positive g, s and q.
- su2_bracket checks the cross-product squared norm formula.
- inverse_length_obstruction proves that C/L for a positive constant C cannot have a positive lower bound on arbitrary positive real-valued lengths. The physical dilation itself is proved on paper in 7.5.

## Transfer.lean

- exclude_low_weight formalises the ordered sequence implication in 7.6. For a putative low interval (0,E*], divide the corresponding contribution by r^n. Its consecutive ratio is bounded below by a = exp(−b E*/ℏ)/r > 1 whenever that contribution is nonzero. Reindex if the upper bound starts later. C is the whole scaled correlation. B is the scaled low part and w its starting weight. A bounded sequence with these properties has w = 0 by the explicitly supplied least-upper-bound property. Positivity at a later starting time would follow from nonzero positive spectral measure. The Lean proof assumes the inequalities and order completeness, not the spectral representation or estimate that must produce them.
- two_links proves the final obstruction when two separate conditional comparisons each have affinity below one half.
- affinity_log checks the midpoint algebra after a variance bound has supplied concavity. It does not formalise differentiation under the integral.

The order and field instances are explicit parameters. The files use no user-declared axioms or holes. Standard Lean logical dependencies are printed per declaration. Verification.txt contains the actual reports. No Lean statement in this package constructs continuum Yang–Mills theory.

