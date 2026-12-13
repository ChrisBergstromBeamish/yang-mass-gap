**A1 verdict.** On the marked colour loop, the signed circuit, the common phase, and the free return each give the sharp floor \(E_C\ge \nu_Cs/2\). They give different answers at \(J_C=0\). The signed circuit excludes every neutral wave. The common phase and the free return both admit a neutral wave **at** the floor. The sign-outside circuit and the double circuit each admit neutral waves of **every** positive energy. The standing-wave axiom determines the answer for a specified family of trips. The files leave open which family a complete colour wave must traverse. [Colour §§3.8, 3.14](./idx_space_colour.txt) · [Part IV §§3.2–3.3](./idx_part4_object_granularity.txt)

## 1. The three floors and the two no-floor members

The setup in the question’s words is “a marked loop. Its waves change sign on one circuit, so the harmonics are \(m=b+\frac12,\ b\in\mathbb Z\).” Write \(q_m=|b_m|^2\). On any finite set of lines,
\[
 I_C=\sum_m q_m,\qquad
 J_C=\sum_m m q_m,\qquad
 E_C=\nu_C\sum_m |m|q_m,\qquad \nu_C>0,\quad s>0.
\]
All bounds below are exact.

| Closing required | Proof | Result at \(J_C=0\) |
|---|---|---|
| **(a) Circuit with its sign**, \(J_C=(k+\tfrac12)s\) | \(2k+1\) is an odd integer, so \(\lvert J_C\rvert=s\lvert 2k+1\rvert/2\ge s/2\). The proved cone gives \(E_C\ge\nu_C\lvert J_C\rvert\ge\nu_Cs/2\). | Excluded by `circuit_closing_excludes_zero`. |
| **(b) Common phase**, \(I_C=ks\), wave nonzero | Some \(q_m>0\), so \(I_C>0\) and the integer \(k\ge1\). Every \(\lvert m\rvert\ge\tfrac12\). Multiplying by \(\nu_Cq_m\) and summing gives \(E_C\ge(\nu_C/2)I_C\ge\nu_Cs/2\). | Allowed at the floor. |
| **(c) Free return**, \(2E_C/\nu_C=ks\), \(E_C>0\) | \(k=2E_C/(\nu_Cs)\) is a positive integer. Thus \(E_C=k\nu_Cs/2\ge\nu_Cs/2\). On this Form, the proved cone result identifies \(E_C>0\) with a nonzero wave. | Allowed at the floor. |

These bounds are attained. Putting action \(s\) on \(m=+\tfrac12\) gives \((I_C,J_C,E_C)=(s,s/2,\nu_Cs/2)\) and passes all three rows. Putting action \(s/2\) on **each** of \(m=\pm\tfrac12\) gives \((s,0,\nu_Cs/2)\). This second wave passes the common-phase, free-return, sign-outside, and double-circuit tests. [Colour §§3.2–3.3, 3.8](./idx_space_colour.txt) · [Colour cycle actions and closings](./lean_TripsColour.lean)

**Untwisted case and general half-shift.** The periodic comparison Form \(C_+\) on file has **zero mean**. Its harmonics are the nonzero integers, so \(\omega_m\ge\nu_C\). Row (b) therefore gives the sharper, attained floor **\(E_C\ge\nu_Cs\)**. Action \(s\) on \(m=1\) attains it. For any \(2\epsilon\in\mathbb Z\), integer translation of the band index reduces \(\mathbb Z+\epsilon\) either to \(\mathbb Z\) or to \(\mathbb Z+\tfrac12\). With the on-file exclusion \(m=0\), the respective least \(|m|\) are \(1\) and \(1/2\). If one instead includes a zero harmonic in the displayed sums, \(q_0=s\) alone gives \(I_C=s,\ E_C=0\). The zero-mean condition is what removes this member on \(C_+\). [Colour §§3.1–3.2 and Appendix C, `Wave`](./idx_space_colour.txt)

**Written members for the two no-floor claims.** Fix any target energy \(e>0\) and any available \(h>0\) with \(h,-h\in\mathbb Z+\epsilon\). Every half-shift in the question has these reflected lines. Set
\[
 b_h=b_{-h}=\sqrt{\frac{e}{2\nu_C h}},\qquad b_m=0\quad(m\ne\pm h).
\]
Then
\[
 J_C=h\,\frac{e}{2\nu_Ch}-h\,\frac{e}{2\nu_Ch}=0,\qquad
 E_C=e,\qquad I_C=\frac{e}{\nu_Ch}.
\]

1. **Sign outside the trip, T1.** The trip action is \(2\pi J_C=0\) and the factor is \(1\). Taking \(\operatorname{amp}(n)=z\ne0\) gives average \(z\) for every \(N\ge1\). This member stands on T1.
2. **Double circuit, T3.** The data return exactly, the trip action is \(4\pi J_C=0\), and the same constant route family has average \(z\). This member stands on T3.

The construction also works on **every prescribed finite support containing both signs** and no zero harmonic. Split \(e/2\) into positive line energies on each direction, then put \(q_m=e_m/(\nu_C|m|)\). The two directions contribute \(+e/(2\nu_C)\) and \(-e/(2\nu_C)\) to \(J_C\). A nonempty support entirely in one direction cannot have \(J_C=0\). Thus the witness does not depend on choosing the lowest band or fixing a number of occupied lines. [Colour §§3.3, 3.6](./idx_space_colour.txt)

## 2. What the trip model decides on the circuit

The module gives the following wording for ROUTE-TURN:

> ROUTE-TURN (**AXIOM (the standing-wave axiom, msg_1047)**): the routes of a wave include its trips round its internal turn, a closed cycle of the wave's own data traversed `n` times, and every trip number is an open route (`amp n ≠ 0`).

Its wording for TRIP-SIGN is:

> TRIP-SIGN (**UNTRACED**, used only through `TripPhaseReturn` with `σ ≠ 1`): when a cycle returns the wave to `σ` times itself, `σ` multiplies each trip's contribution. It is AP1's joining phase `ϑ` (OPEN in AP1). No result of this module uses it with `σ ≠ 1`.

The `TripPhaseReturn` declaration’s own docstring confirms the status of the extra factor: “For `σ ≠ 1` this also uses TRIP-SIGN (UNTRACED): the turn's return multiplies each trip's contribution, AP1's joining phase `ϑ` (OPEN in AP1).” [TripsWholeTurn, module premises and `TripPhaseReturn`](./lean_TripsWholeTurn.lean)

The exact definitions, with \(a_n=R.\mathrm{amp}(n)\), are

\[
\begin{aligned}
\texttt{TripRoutes}&:\quad a:\mathbb N\to\mathbb C,\quad \forall n,\ a_n\ne0,\\
\texttt{EachTrip}(R,u)&\iff \forall n,\ a_{n+1}=u\,a_n,\\
\texttt{WaveExists}(R)&\iff
 \exists z\ne0,\quad \lim_{N\to\infty}\frac1N\sum_{n<N}a_n=z,\\
\texttt{TripPhase}(s,A,R)&\iff\texttt{EachTrip}(R,e^{iA/s}),\\
\texttt{TripPhaseReturn}(s,A,\sigma,R)&\iff
 \texttt{EachTrip}(R,\sigma e^{iA/s}).
\end{aligned}
\]

For \(|u|=1\), `partialSum_bounded_iff` gives bounded partial sums exactly when \(u\ne1\). At \(u=1\) the sum is \(Na_0\). `abel_of_eachTrip` gives the same decision with the normalized attenuated sum. Both theorems take `EachTrip R u` as a **hypothesis**. `wave_exists_iff_wholeTurn` and `wave_exists_iff_return` likewise take the respective phase hypothesis. [TripsWholeTurn, `EachTrip` through `wave_exists_iff_return`](./lean_TripsWholeTurn.lean)

**The sign is undecided by these definitions.** For every \(A\), \(s>0\) and \(z\ne0\), put \(v=e^{iA/s}\). The two written families
\[
 a_n=zv^n,\qquad \widetilde a_n=z(-v)^n
\]
both satisfy every field of `TripRoutes`. Their one-passage factors differ. Their **entire even subsequences agree**, with \(a_{2n}=\widetilde a_{2n}=z e^{2inA/s}\). Thus knowing the action \(A\), the endpoint \(-w\), and even every double-circuit contribution cannot distinguish their one-passage factors. At \(J_C=0\) the distinction is directly visible: the first family is constant, the second alternates and its average tends to zero.

On literal equality of the full nonzero wave data, one circuit ends at \(-w\ne w\). Two carrier circuits return \(w\) exactly. If that exact return defines one trip, `wave_exists_iff_wholeTurn` gives T3. If a single carrier circuit defines one trip and its returned sign multiplies its contribution, `wave_exists_iff_return` gives T2. The source explicitly lists the sign-outside treatment as T1. Under READ-TURN, all three imply \(2J_C\in s\mathbb Z\), while only T2 excludes zero. [Colour §3.8(iv)](./idx_space_colour.txt)

**STOP: deriving TRIP-SIGN from \(w\mapsto-w\), because `TripRoutes` contains no map from the returned wave data to the next route contribution.**

## 3. What counts as a turn

READ-TURN and the literal closed-data reading of ROUTE-TURN pick out different cycles. A READ-TURN map acts by \(u\mapsto R_tu\circ\varphi_t^{-1}\), with the **same** map on displacement and velocity. On \(C_0\), with the mark read as a chart, the continuous carrier motions are rotations and the real value has no nontrivial continuous sign motion. This gives the circuit up to direction and rate. Along a common oscillator phase or a free mode evolution, the new displacement depends on the old velocity whenever the rotation sine is nonzero. That excludes each **flow** under READ-TURN even though its endpoint is an exact return. [Colour §3.8(iv) and the READ-TURN definition](./idx_space_colour.txt)

In coefficient data the common phase through \(2\pi\) and the free evolution through \(4\pi/\nu_C\) are both exact loops. **Each admits a `TripRoutes` realization**: for its on-file action \(A\), take \(a_n=z e^{inA/s}\) with \(z\ne0\). **Whether a complete colour wave physically makes those trips is open.** `TripRoutes` has no field for a carrier, an orbit, or the eligibility of an orbit. In particular, `colour_closings` takes separate \(R_1,R_2,R_3,R_4\) and separate phase hypotheses. Its conclusion gives four equivalences, one for each supplied route family. [TripsColour, `colour_closings`](./lean_TripsColour.lean) · [DefinedTurns, `selected_cycle_total`](./lean_DefinedTurns.lean)

Reading ROUTE-TURN to include **every** exact coefficient cycle would require both the common-phase and the free-return closings. It would also include the mixed exact cycles of the rank-three lattice in colour §3.8(iii). The word “its” in “its internal turn” and the Lean structure supply no such universal selection. READ-TURN is **UNTRACED**. Its circuit classification is derived conditional on that reading. [Colour §§3.8(iii–iv), 3.14 n1](./idx_space_colour.txt)

## 4. What the spin floor transfers to colour

**The spin floor uses the common-phase action \(Q=\sum_j|b_j|^2\).** The precise comparison in its proof matters. Writing \(b=\sqrt Q\,e^{-i\chi}u\) gives \(\Theta=Q(d\chi-a)\). At fixed \(u\), one common-phase circuit has \(\oint\Theta=2\pi Q\). After reduction at fixed \(Q\), the two-form is \(Q\,da\). For every \(D\ge2\) it has period \(2\pi Q\) on every projective line in \(\mathbb{CP}^{D-1}\). G18–G20 test the phase transition between the two charts after one circuit of their overlap. Its multiplier is \(e^{2\pi iQ/s}\). C-LIFT requires that comparison to close on an admitted complete family, giving \(Q=ns\). G22–G23 then use \(E\ge\omega_0Q\). The reading in that minimization is total positive action, distinct from the signed reading of a spatial spin rotation. [Granularity bridge, G17–G23](./bridge_granularity.txt) · [Spin §3.7](./idx_space_spin.txt)

**On colour the same calculation gives the period \(2\pi I_C\).** Part IV §3.3(iii) explicitly records \(I\,da\) on the six real spaces, including its period on any pair of canonical modes. If the comparison of a complete colour packet is this phase comparison, its closing is \(e^{2\pi iI_C/s}=1\), hence \(I_C\in s\mathbb Z\), and row (b) applies. This conclusion also follows directly for any number of occupied lines from `colour_common_returns` and a common-phase trip hypothesis, including a single occupied line. [Part IV §3.3](./idx_part4_object_granularity.txt) · [TripsColour, `colour_common_returns` and `colour_closings`](./lean_TripsColour.lean)

Part IV supplies the reason the transfer is conditional. Its §3.2 labels **“\(J=Q\) for a packet's own cycle (K-X.7)” UNTRACED**, and §3.3(iii) leaves the physical comparison on the six real spaces with each space’s holder. One axiom and one unit fix how a specified action is tested. The missing colour identification is that \(I_C\) is the reading of a required packet comparison. The common-phase period and the value of the unit are already on file. [Part IV §§3.2–3.3 and card c6](./idx_part4_object_granularity.txt)

## 5. Verdict and premise audit

**The physical floor is conditional on a named closing.** **DEFINITION:** \(I_C,J_C,E_C\) are the modal sums on the specified Form. **UNTRACED as a physical selection:** CC-P01/CC-P02 identify that Form with colour. **AXIOM:** ROUTE-TURN, TRIP-PHASE and EXIST-READING test the trips a wave makes, with one unit on every space. **OBSERVED:** ANCHOR-EXT is provisional for opened experimental routes, and AN-1 anchors \(s=\hbar\). **DERIVED:** the cycle actions, returns, conditional closings, all three sharp inequalities, and both no-floor families. **UNTRACED:** READ-TURN, the one-circuit treatments T1 and TRIP-SIGN/T2, TRIP-CLOSED/T3 as the required trip, and the packet comparison \(J=Q\) when transferred to colour. **NOT YET SHOWN:** which comparisons every complete colour wave must pass. Thus the signed closing gives the floor and excludes neutrality, either positive-action closing gives the floor while admitting neutrality, and T1 or T3 alone admits every positive energy at neutrality. **IMPORT:** none in these implications. [Colour §§3.8, 3.14](./idx_space_colour.txt) · [Standing waves §3.1](./idx_attr_standing_waves.txt) · [Part IV §§3.2–3.3](./idx_part4_object_granularity.txt)

| Law or premise | What rests on it | Disposition |
|---|---|---|
| CC-P01/CC-P02, the marked twisted Form | Application of the finite-mode mathematics to physical colour | On the colour law list. The calculations above use exactly this Form. |
| ROUTE-TURN, TRIP-PHASE, EXIST-READING | Physical interpretation of an in-step sum on a specified trip | Author’s standing-wave **AXIOM**. |
| Cone, spectral minimum, cycle actions and returns | The mathematical implications in rows (a)–(c) | **DERIVED** on the Form, criterion 1. |
| READ-TURN and T1/T2/T3 | Selection of the circuit and the meaning of one trip round it | **UNTRACED**, on the law list. No one-passage treatment is selected by the return alone. |
| C-LIFT and C-DOMAIN | Whole \(Q\) for the admitted spin families | Part IV identifies C-LIFT as the **AXIOM** in the bridge’s words. C-DOMAIN remains **UNTRACED**. |
| K-X.7 and the colour trip domain | Whole \(I_C\) as a requirement on complete colour waves | **UNTRACED**. The period is **DERIVED**. The required physical comparison has its own holder. |

## 6. Lean statements

These are statement signatures, without proof bodies checked by Lean. The first block uses `harm`, `Wave`, `readJ`, and `readE` in their source namespace, with `open scoped BigOperators`. In that source `readE` is **\(E_C/\nu_C\)**. The integer `k` in `common_phase_floor` represents **every** half-shift by \(\epsilon=k/2\). [Colour Appendix C, definitions and `select_form_colour`](./idx_space_colour.txt)

```lean
/-- `hν`, `hs`: DEFINITION of the positive parameter domain.
`hodd`: DEFINITION of the twisted half-shift k/2.
`hcone`: DERIVED colour cone. `hclose`: DERIVED signed closing
conditional on circuit selection and TRIP-SIGN (UNTRACED). -/
theorem signed_circuit_floor {ν s E J : ℝ} (k : ℤ)
    (hν : 0 < ν) (hs : 0 < s) (hodd : k % 2 ≠ 0)
    (hcone : ν * |J| ≤ E)
    (hclose : ∃ l : ℤ, J = ((l : ℝ) - (k : ℝ) / 2) * s) :
    s / 2 ≤ |J| ∧ ν * s / 2 ≤ E := by sorry

/-- `hν`, `hs`: DEFINITION of the parameter domain. `hw`: DEFINITION
of finite line actions on the Form, including the nonzero harmonics.
`hocc`: DEFINITION of occupation. `hclose`: common-phase closing,
DERIVED when that comparison is required (selection UNTRACED).
The spectral bound and the bound by total action also hold before closing. -/
theorem common_phase_floor {ν : ℝ} (k : ℤ)
    (S : Finset ℤ) (q : ℤ → ℝ) (hν : 0 < ν)
    (hw : Wave ((k : ℝ) / 2) S q) :
    let ε : ℝ := (k : ℝ) / 2
    let d : ℝ := if k % 2 = 0 then 1 else 1 / 2
    (∀ j ∈ S, d ≤ |harm ε j|) ∧
    ν * d * (∑ j ∈ S, q j) ≤ ν * readE ε S q ∧
    (∀ (s : ℝ) (hs : 0 < s) (hocc : ∃ j ∈ S, 0 < q j)
       (hclose : ∃ l : ℤ, (∑ j ∈ S, q j) = (l : ℝ) * s),
       ν * d * s ≤ ν * readE ε S q) := by sorry

/-- `hν`, `hs`, `hE`: DEFINITION of the positive branch.
`hclose`: DERIVED free-return closing conditional on selection
of that return (UNTRACED). Independent of the number of lines. -/
theorem free_return_floor {ν s E : ℝ}
    (hν : 0 < ν) (hs : 0 < s) (hE : 0 < E)
    (hclose : ∃ k : ℤ, 2 * E / ν = (k : ℝ) * s) :
    ν * s / 2 ≤ E := by sorry

/-- `hν`: DEFINITION of the frequency domain. `hp`: DEFINITION of
nonnegative prescribed line energies on finite nonzero harmonics.
DERIVED coefficient construction. Splitting the energies equally
between directions gives the neutral family. Concentrating the energy
at a lowest harmonic gives the sharpness witnesses. -/
theorem prescribed_line_energies {ε ν : ℝ}
    (S : Finset ℤ) (p : ℤ → ℝ)
    (hν : 0 < ν) (hp : Wave ε S p) :
    ∃ c : ℤ → ℂ,
      (∀ j, Complex.normSq (c j) =
        if j ∈ S then p j / (ν * |harm ε j|) else 0) ∧
      ν * readE ε S (fun j => Complex.normSq (c j)) =
        (∑ j ∈ S, p j) ∧
      ν * readJ ε S (fun j => Complex.normSq (c j)) =
        (∑ j ∈ S, if 0 < harm ε j then p j else -p j) := by sorry

/-- `hν`, `he`, `hband`, `hpos`, `hneg`: DEFINITION of a prescribed
positive energy and a support with both directions and no zero harmonic.
DERIVED no-floor member for T1 and T3 at every positive unit.
T1 or T3 as a physical selection is UNTRACED. -/
theorem neutral_at_every_energy {ε ν e : ℝ} (S : Finset ℤ)
    (hν : 0 < ν) (he : 0 < e)
    (hband : ∀ j ∈ S, harm ε j ≠ 0)
    (hpos : ∃ j ∈ S, 0 < harm ε j)
    (hneg : ∃ j ∈ S, harm ε j < 0) :
    ∃ c : ℤ → ℂ,
      (∀ j, c j ≠ 0 ↔ j ∈ S) ∧
      readJ ε S (fun j => Complex.normSq (c j)) = 0 ∧
      ν * readE ε S (fun j => Complex.normSq (c j)) = e ∧
      (∀ s : ℝ, 0 < s →
        ∀ d ∈ ({1, 2} : Finset ℕ), ∃ l : ℤ,
          (d : ℝ) * readJ ε S (fun j => Complex.normSq (c j)) =
            (l : ℝ) * s) := by sorry
```

The second block belongs in `CollapseFromObservation.Trips`. The first statement gives the route families themselves. At \(\sigma=-1\) its last identity gives agreement on every even trip. The second states the spin-to-colour implication with the missing identification exposed as a hypothesis.

```lean
/-- `hz`: DEFINITION of an open initial route.
`hσ`: DEFINITION of a lossless return. DERIVED formal route families.
ROUTE-TURN, TRIP-PHASE and EXIST-READING are AXIOM in physical use.
Applying the σ factor to a physical return with σ ≠ 1 is the
additional UNTRACED TRIP-SIGN hypothesis. -/
theorem route_factors_with_and_without_return (s A : ℝ) {z σ : ℂ}
    (hz : z ≠ 0) (hσ : ‖σ‖ = 1) :
    ∃ R T : TripRoutes,
      R.amp 0 = z ∧ T.amp 0 = z ∧
      TripPhase s A R ∧ TripPhaseReturn s A σ T ∧
      (TripPhaseReturn s A σ R ↔ σ = 1) ∧
      (∀ n : ℕ, T.amp n = σ ^ n * R.amp n) := by sorry

/-- `hs`: DEFINITION of the positive unit.
`htrip`: AXIOM TRIP-PHASE for the supplied packet routes and reading K.
`hread`: UNTRACED identification of that required packet reading with
the common action on colour (K-X.7 applied here). DERIVED closing.
TripRoutes and WaveExists carry ROUTE-TURN and EXIST-READING (AXIOM)
with ANCHOR-EXT (OBSERVED, provisional). -/
theorem colour_packet_common_closing {s K : ℝ}
    (S : Finset ℤ) (c : ℤ → ℂ) (R : TripRoutes)
    (hs : 0 < s) (htrip : TripPhase s (2 * Real.pi * K) R)
    (hread : K = colourI S c) :
    R.WaveExists ↔ ∃ l : ℤ, colourI S c = (l : ℝ) * s := by sorry
```

## 7. What is not yet understood

| Holder | Exact gap | What would close it |
|---|---|---|
| `idx_space_colour.txt` §3.8(iv), §3.14 n1, K-C.1, card c6(iii) | Which colour cycles a complete wave must traverse. READ-TURN selects the circuit. The full data have further exact cycles. | Identify the required comparison or comparisons from the Form, with their action on both displacement and velocity. |
| `lean_TripsWholeTurn.lean`, ROUTE-TURN and TRIP-SIGN; `idx_space_colour.txt` §3.14 n1′ | What one route contributes when the circuit returns \(-w\). The even-trip contributions admit both one-passage factors. | Identify the one-passage route amplitude from the returned datum, or establish that route indices count exact double returns. A tagged, independently standing neutral wave of positive energy would distinguish T2 from T1 and T3 on \(C_0\). |
| `idx_part4_object_granularity.txt` §3.2 K-X.7, §3.3(iii), §4.2 c6 | Whether the complete colour packet must pass the common-phase comparison whose period is already \(2\pi I_C\). | Establish that this comparison applies to the packet. That identification alone supplies row (b), even if a different cycle reads signed colour. |
| `idx_space_colour.txt` §§3.9, 3.14 n4; `idx_space_spin.txt` §3.7 | Which colour waves make their own trips, as distinct from a colour factor in a jointly returning whole. | Identify the trip domain for the packet under test. The neutral witnesses above give the exact verdict for each separate comparison. |

Workspace availability: `rg` and the named `physics/` tree, including `FROZEN.json`, the process templates, both word checkers and the Lean roots, were unavailable. I used PowerShell to check the nine supplied top-level source extracts. The Lean signatures were not compiled and the word checks were not run.