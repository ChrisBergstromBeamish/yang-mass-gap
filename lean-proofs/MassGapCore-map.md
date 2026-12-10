# MassGapCore: completed formal scope

The file `MassGapCore.lean` compiles with `lean +leanprover/lean4:v4.37.0-rc1 MassGapCore.lean`.
It imports only `Std`. All 25 theorem declarations have `#print axioms` checks.
The audit contains only `propext`, `Classical.choice`, and `Quot.sound` where needed;
two theorems use no axioms. No `sorryAx`, proof placeholder, warning or custom physical
axiom occurs. `mass-gap-lean-check.txt` is the full build and axiom report.

## Main checked result

`assembled_finite_mode_gap` proves the following over rational quantities for a finite
list of modes:

- Every modal action is nonnegative and every modal frequency is at least omegaMin.
- The summed action is at least actionMin, with both minima strictly positive.
- The full remainder obeys binding >= -beta * energySum, with 0 <= beta < 1.
- The total excitation energy is exactly energySum + binding.

Then total >= (1-beta) * (omegaMin * actionMin) > 0.
This is a lower bound. It does not assert equality with the exact spectral gap.
The hypotheses are the physical and analytical obligations of the reference documents.

## Theorem map

| Reference | Checked declarations | Exact scope |
|---|---|---|
| L01 | `positive_action_from_vacuum_kernel` | Given nonnegative action, an exact zero-action/empty-state kernel, and empty implies vacuum within a supplied sector, a non-vacuum candidate has positive action and is occupied. This is strict positivity, not a uniform floor. |
| L02 | `quantized_mode_action_floor`, `zero_label_has_zero_action`, `positive_quantized_action_has_nonzero_label` | A positive unit times a nonzero natural mode label is at least one unit. This does not prove the phase-action relation or action quantization. |
| L02 | `signed_labels_can_cancel` | Two nonzero signed integer labels can sum to zero. |
| L03 | `frequency_floor_from_radius_cap`, `frequency_floor_positive` | Given omega >= 0, radius <= Rmax > 0 and omega*radius >= vmin > 0, omega >= vmin/Rmax > 0. The modal relation and radius cap are explicit assumptions. |
| L03 | `unbounded_radius_obstruction` | For every rational B > 0, omega=B/2 and radius=2/B are positive, omega*radius=1 and omega<B. |
| L03/L04 | `finite_mode_sum_bound`, `finite_modes_positive_floor` | Nonnegative modal actions and a common frequency floor give a lower bound on the finite mode-energy sum. |
| L04 | `complete_energy_with_relative_binding`, `assembled_finite_mode_gap` | A relative negative-remainder bound preserves a positive fraction of the store floor. |
| L04 | `worked_gap_value`, `full_binding_cancellation` | Exact delta=3/2 example at beta=1/4, omegaMin=2, actionMin=1; positive store 1 can be cancelled by binding -1 if no restriction is supplied. |
| L05 | `finite_excited_support_mixture_floor` | A finite nonnegative mixture of rows, normalized to one and with every listed energy >= delta, has mean energy >= delta. Zero-weight rows can be omitted. |
| L02/L05 | `quantized_excited_mixture_action_floor` | A finite normalized nonnegative mixture supported on positive integer action eigenvalues has action expectation >= one unit. It does not require the expectation itself to be integral. |
| L05 | `fractional_action_expectation_example` | Equal weights on action labels 1 and 2 give expectation 3/2. |
| L05 | `vacuum_admixture_below_excited_level` | For 0<p<1 and E1>0, the mean pE1 lies strictly between zero and E1. “Different from the vacuum vector” is therefore not the excitation-class condition. |
| L05 | `coherent_form_nonnegative`, `basis_bounds_do_not_control_cross_terms`, `coherent_counterexample_to_positive_form_floor` | The nonnegative form q(x,y)=(x-y)^2 is one on each coordinate basis vector but zero on (1,1), whose norm squared is two. Basis-only bounds cannot prove a form bound with uncontrolled coherent cross terms. |
| L07 | `decoupled_two_sector_floor` | If sector energies are nonnegative, each excited sector has its own floor, and at least one sector is excited, their additive total exceeds any common lower bound of those floors. This is finite scalar algebra, not a Hilbert tensor-product theorem. |
| L07 | `extra_gapless_sector_obstructs_combined_floor` | A zero-energy first sector plus a second energy B/2 defeats any proposed combined positive floor B. |
| L01/L07 | `visibility_does_not_remove_sector_obligation` | A gap quantified over a sector still applies to a member whose observation predicate is false. |
| L03 | `positivity_is_not_a_uniform_floor` | Positive rational energies exist below every proposed positive bound. |

## Explicitly outside the compiled file

- Infinite-dimensional Hilbert spaces, self-adjointness and closed quadratic forms.
- The distinction between the vacuum vector and the full vacuum subspace, except in
  the scope comments. The physically relevant normalized orthogonal excitation class
  must be constructed separately.
- The continuum spectrum and the extension from a form core to its closure.
- Lie groups, manifolds, Laplacian spectra and internal wave equations.
- The complex exponential/action closure equivalence.
- The physical source/response bridges, coupling stability and collapse admission.
- Identification with a nontrivial four-dimensional quantum Yang--Mills theory.

No compiled theorem establishes the Clay result. The verified contribution is the
finite algebraic proof chain, plus exact counterexamples to weaker premises.
