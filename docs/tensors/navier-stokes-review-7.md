# Navier–Stokes, pages 13.5 to 13.5e, part 7 of 14

From page 13.5a (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-zeros.html), version 5 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-8.md

---

### 4. What the laws can’t see

These histories aren’t flows. Put

    R = v_t + (v·∇)v + ∇p − ν∆v, (4.1)

with the pressure p that keeps div v = 0. Until plain friction begins, R isn’t 0: a flow with no push is analytic in space at every time after its start, so it can’t be at rest outside a bounded region. (In Theorem 1d the motion is hardly ever at rest. There R isn’t 0 because the main part of (v·∇)v is A²(a·∇)a, and that isn’t a gradient.) But at every time between zeros

    ∫ R·v dx = ½K′ + νE = 0,   ∫ R·∆v dx = −½E′ − νH₂ + S = 0. (4.2)

R isn’t small. For large A it’s nearly (v·∇)v + ∇p, which goes with A², while v_t and ν∆v go with A. So each history is an exact flow of Navier–Stokes with a large outside push that **does no net work and adds nothing to the total squared spin, at any moment**. None of the ten laws can see it. In Theorem 1d not even L8 to L10 at every single place can.

**What does see it.** These things hold for flows, and not for our histories:

- *The equation itself.* R isn’t 0.
- *The energy of each direction.* In a flow the total of u₃² changes only by friction and by pressure: its rate is −2ν∫|∇u₃|² + 2∫p ∂₃u₃ dx. The histories of Theorem 1b keep this balance for the three directions together, which is L2, and not for each one alone. In Theorem 1d, too, we made sure of the three together only.
- *The energy balance at every single place.* In a flow energy gets into a region only through its surface, and the equation says exactly how much. In Theorem 1b it gets from copy to copy across a place where the fluid is at rest. So these histories keep L8 to L10 only because totals over all of space stand on the right. Add up only the places where ∇ψ isn’t 0, and take ψ = 1 on one ball of a copy and ψ = 0 beyond the gap around it: then the right side is 0, with the pressure or without, and the left side isn’t while the copy is being given energy. In Theorem 1 the whole motion changes its speed at once to give the small core its energy: in ½ < |x| < 1, where v = m(t)f, R·v contains m′m|f|², and on at least one side of the first or the last zero that grows without limit, while the other terms stay limited. In Theorem 1d energy gets from place to place only by friction and through moving fluid, and there never more of it than a flow that fast could bring. But the flow isn’t what brings it: F in (3.35) isn’t −(|v|² + 2p)v.
- *The spin at every single place.* L3 is a total. For a flow it also holds for each region by itself, with what flows through its surface. In our histories the stretching in one ball of a copy is made up for by the opposite stretching in the other ball. L3 holds for the two together, and for neither alone. L10 limits how fast squared spin can get from one to the other, and our histories keep that limit. But as with L9 they break it if you add up only the places where ∇ψ isn’t 0. Those of Theorem 1d keep that too. What they don’t keep is the way: Q in (3.36) isn’t −|ω|²v.
- *One start, one flow.* As long as a flow is smooth, its start decides it. Two of our histories agree up to a time shortly before the first zero and then part, while both are still smooth.
- *A flow is never at rest in a whole region.* After its start and between zeros it is analytic in space and time (Masuda, 1967; Foias and Temam, 1989). Ours are at rest outside a ball until plain friction begins. Those of Theorem 1d aren’t, after their start. But they aren’t analytic either: the part b is 0 in a whole region and not everywhere.
- *Going round without spin, and the fastest spin.* In a flow only friction changes how fast the fluid goes round a closed curve without spin. And the fastest spin grows only by being stretched, right where it is. The histories of Theorem 1d break both, and a larger A doesn’t help (the end of step 6 there).
- *No zero by shrinking one motion.* In a flow the motion before a zero can’t be one and the same motion, only smaller and faster in step with √(T − t) ([Nečas, Růžička and Šverák, 1996](https://doi.org/10.1007/BF02551584); [Tsai, 1998](https://doi.org/10.1007/s002050050099)). The core in Theorem 1, and the one in Theorem 1d, come very close to that.
- *All the exact balances of the H_n at once.* Theorem 1a meets the first N of them, for any N, on any finite stretch of time. Theorem 1c meets them together with all ten laws, again on any finite stretch of time. We don’t know whether all of them can be met together. With the local laws of Theorem 1d we have only the first, L3.

The histories of Theorem 1 also break L8 and L9. Those of Theorems 1b and 1c don’t, and those of Theorem 1d keep L8 to L10 in the strong form. In Theorem 1d there’s a local law for the helicity as well, (3.36a).

**So this is where to look.** Any proof that there is no zero has to use something that these histories break. That is the use of them: they say what isn’t enough. To limit how fast momentum, energy and spin can move isn’t enough, not by totals over all of space (Theorem 1b) and not at every single place (Theorem 1d). What our histories don’t have is that the flow itself brings them, by the exact way the equation gives, and that the fastest spin grows only where it’s stretched. That might be enough. Caffarelli, Kohn and Nirenberg (1982) used the energy balance at every place, as an inequality, to show that the breakdowns of a flow fill very little of space and time. Scheffer and Ożański showed that this inequality alone doesn’t rule out a breakdown (section 7).

### 5. The fact that would settle it

**Theorem 2.** For a flow or a history that is smooth on [0, T):

    no zero at T   if and only if   ∫₀ᵀ E² dt is finite. (5.1)

And as long as it is finite, for every n ≥ 1

    H_n(t) ≤ H_n(0) exp( (c_n/ν³) ∫₀ᵗ E² ds ). (5.2)

*Proof.* Drop −νH_{n+1} in (2.3): H_n′ ≤ (c_n/ν³)E² H_n, and (5.2) follows. With n = 1, E stays limited. The other way: if E stays limited on [0, T), so does the total of E² over that finite time. ∎

For flows, “finite total, so no zero” is a known criterion. In the usual notation E² = ‖∇u‖₂⁴, and ‖u‖₆ ≤ c‖∇u‖₂. So u is in L⁴ over time and L⁶ over space, with 2/4 + 3/6 = 1: the class of Ladyzhenskaya, Prodi and Serrin. Beirão da Veiga (1995) put such criteria in terms of ∇u, where the same case reads 2/4 + 3/2 = 2.

**Theorem 3 (the exact line).** Let w(E) ≥ 0 be a function that doesn’t fall as E grows.

- (a) If ∫₁^∞ w(s)/s³ ds is infinite, then ∫w(E)dt is infinite on every smooth stretch that ends in a zero. So a limit on that total rules out all zeros.
- (b) If ∫₁^∞ w(s)/s³ ds is finite, there is a history from the start v₀ of Theorem 1, with infinitely many zeros, for which ∫w(E)dt is finite over any finite time. So a limit on that total, added to the seven laws, leaves the number open. With the start v₀ of Theorem 1b the same holds for all ten laws, and with the start v₀ of Theorem 1d for L1 to L7 and the local laws (3.31) to (3.33).

*Proof.* (a) By (2.6), E(t) ≥ c(T − t)^{−1/2} before a zero at T. Put s = c(T − t)^{−1/2}. Then over the last ε of the stretch

    ∫w(E) dt ≥ 2c² ∫ w(s)/s³ ds,   from s = c/√ε to ∞. (5.3)

(b) By (3.7), (3.11) and (3.13), E ≤ C′r^{−1/2} at the distance r from the nearest zero, with one C′ for all Z (for Theorem 1b by (3.27), for Theorem 1d by step 6 there). So over a gap of length ℓ the total of w(E) is at most 4C′² ∫w(s)/s³ ds from s = C′(2/ℓ)^{1/2} to ∞. That goes to 0 with ℓ. Choose the gaps ℓ₁, ℓ₂, … so short that the sum of these totals is finite and Σ √ℓ_i ≤ S₀. Before the first zero and after the last one the total is finite in the same way. ∎

**What was known.** That a limit on the total of E²/ln(1 + E) is enough for flows follows from Theorem 1.1 of [Montgomery-Smith (2005)](https://arxiv.org/abs/math/0301207), with u in L⁶, because ‖u‖₆ ≤ c√E.

**Which half is about flows.** Part (a) needs only (2.6), so it holds for the true flows of (1.1). Part (b) is about histories. It isn’t a theorem about flows.

**The unit of E.** E isn’t a pure number, so ln(1 + E) means that E is read in some unit. Any unit will do. For a ≥ 1, ln(1 + E) ≤ ln(1 + aE) ≤ a ln(1 + E), so a change of unit doesn’t change which of the totals below are finite. The test in (a) and (b) doesn’t change either.

In powers of E the line is at 2. For w = E^q with q < 2 the integral in (b) is finite. The word “no” below means: the laws and that limit together leave the number open. It doesn’t mean that the equation does.

| A limit on the total over time of | Does it settle the question, together with the ten laws? |
|---|---|
| E (known, by L2) | no |
| E^q with q < 2 | no |
| E²/(ln(1 + E))² | no |
| E²/ln(1 + E) | **yes: no zeros** |
| E² | **yes: no zeros** |

**Why the laws don’t reach it.** Look at a flow κ times finer: κu(κ²t, κx) is a flow again. E becomes κE, and times get shorter by κ². So

    ∫E dt becomes (1/κ) ∫E dt,   ∫E² dt stays the same. (5.4)

The total that is limited gets cheaper at every finer size. The total that is needed costs the same at every size (see Tao’s essay, linked in section 7).

**The same fact, as a statement on stretching.** By L3 only S can make E grow. What is known is

    S ≤ νH₂ + (c₁/(2ν³)) E³. (5.5)

If it were S ≤ νH₂ + cE², with some number c that depends on ν and the start only, there would be no zeros. Then E′ ≤ 2cE·E, and

    E(t) ≤ E(0) exp(2c ∫E ds) ≤ E(0) exp(cK(0)/ν). (5.6)

In a flat fluid the stretching is 0. In three directions the gap is one power of E, up to a logarithm: cE² ln(1 + E) would still do.

### 6. What would settle it

- **“It always stays smooth”:** a limit on ∫₀ᵀE² for every flow and every finite T.
- **“It can break down”:** one flow, from a smooth start, whose ∫E² over a finite time is infinite.
- **“Only finitely many zeros”:** a least length for the smooth stretches of each flow. Then (2.8) limits the number.

By Corollary 2 and Theorem 1b the first and the third can’t come from the ten laws alone, and for the start v₀ the second can’t either. By Theorem 1d the same is true with L8 to L10 at every single place.

**With a top speed, or with a smallest size, there are no zeros.** Take the ten laws and add one premise: no part of the fluid moves faster than light. Or this one: the typical size √(K/E) never falls below a smallest size. Then the total of E² has a limit with a number: [A Top Speed and a Smallest Size](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-speed-and-size.html). And for all time a flow that isn’t at rest has no zero if and only if it has a top speed of its own, and if and only if it has a smallest size of its own (Theorem 3 there). The equation itself has no number for either, and some flows pass the speed of light. So from the laws the question is undecidable: one start allows both answers. With either of the two added it is decided (Theorem 4 there). What can be said when you ask for the equation itself comes right after it there (Theorem 6).

### 7. What others have shown

- **Leray saw it for one zero.** In [1934](https://arxiv.org/abs/1604.02484) (section 20) he asked whether his own relations exclude a breakdown. They don’t: he wrote down functions of time for the largest speed, the energy and E that meet all of them and go to infinity.
- **A true law of motion with the same energy balance can break down.** [Tao (2014)](https://arxiv.org/abs/1402.0290) replaced the term (u·∇)u by an average of itself. The balance stays, the average obeys the usual estimates, and momentum and angular momentum can be kept too. There is one breakdown. Tao drew the conclusion first: a proof that every flow stays smooth has to use more than the energy balance and the usual estimates. The breakdown comes about as in Theorem 1b: energy is handed from one copy to a finer one, faster and faster. Simpler models of that kind are older ([Katz and Pavlović, 2005](https://doi.org/10.1090/S0002-9947-04-03532-9)). Tao’s motion solves an equation of its own. Ours doesn’t, and it has as many zeros as you like. In [an essay of 2007](https://terrytao.wordpress.com/2007/03/18/why-global-regularity-for-navier-stokes-is-hard/) he explains why every known limit gets weaker at finer sizes.
- **The energy balance at every place isn’t enough either, as an inequality.** Scheffer (1985, 1987) and [Ożański (2019)](https://arxiv.org/abs/1809.02109) built motions with the true pressure that obey it and break down at one time, at a point or on a Cantor set of points. In one way these motions keep more than those of Theorem 1d: their energy takes the true way, −(|u|² + 2p)u, and only the amount is an inequality. In ours the way is another one. In return the totals are exact, L3 and the ladder hold, and the number of zeros is free.
- **Nor is the exact law for the growth of E.** [Miller (2019)](https://arxiv.org/abs/1910.05415) has an equation that keeps it and breaks down.
- **A table on the right side,** as in (3.34), is where convex integration starts (De Lellis and Székelyhidi; for this equation [Buckmaster and Vicol, 2019](https://arxiv.org/abs/1709.10033)). There a motion solves the equation up to the div of a table, and the table is worked away step by step. There the table stands beside the term (u·∇)u, and in (3.34) it stands in its place. We don’t work it away. We only keep it below δ|v|².
- **With an outside force the true equation can break down infinitely often.** [Galdi and Gazzola (2026)](https://arxiv.org/abs/2606.15189): one smooth start, one flow, a rising sequence of zeros. There the force does work.

We found no earlier statement that such laws leave the **number** of zeros open, that they leave room for a zero when L8 to L10 are held to every single place, or that Leray’s inequality is the exact limit. That’s a search, not a proof that there is none. None of the results above is about Navier–Stokes with no force and a smooth start. For that the question is open. (One breakdown was announced in November 2026. As of 1 January 2027 we know of no confirmation from outside.)

### Appendix: for AI reviewers

This part is only for AI reviewers. It says what is proved where, who checked it, and what nobody has checked.

| Result | Proof | In Lean |
|---|---|---|
| Theorem 1 and Corollaries 1 to 3 | On paper, on this page. | The number side of (ii) and of Corollary 3: [any_set_of_zeros, any_number_of_zeros, roots_are_limited, exactly_these_sets](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/AnyNumberOfZeros.lean). The case with no zero, from the same start: [with_and_without](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/WithAndWithoutZeros.lean). |
| Theorem 1a, (3.3a) | On paper, on this page. | Nothing. |
| Theorem 1b, L8, L9 and L10 | On paper, on this page. | Nothing. |
| Theorem 1c | On paper, on this page. | Nothing. |
| Theorem 1d, the local laws | On paper, on this page. | Nothing. |
| Propositions 1 and 2 | On paper, on this page. | Nothing. |
| Theorem 2 | On paper, on this page. Known. | For one amount in time: [the_missing_fact](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TheFactsDoNotDecide.lean). |
| Theorem 3 | On paper, on this page. | Only the powers, for a single amount that rises no faster than a number times E³, without the other laws: [no_smaller_power](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/NoSmallerPower.lean). |
| The seven laws | L3, L4, L5 and L7 on this page. L1, L2 and L6 are in print. | Nothing. |

**What the Lean theorems say.** For every set Z that is allowed there are amounts H₀, H₁, H₂, … with one shared past and exactly the zeros Z. They keep the energy balance across the zeros and every step of the ladder at once, and they leave room for the exact law of E, as (3.15) needs it. A set Z without a finite sum of √ℓ has none. The amounts are (3.7) with (3.8) and (3.1) as hypotheses. That the whirl has these sizes is on paper, and so are the angle, the smoothness, the ending and the laws L1, L5, L6 and L7. The files rest on Lean’s three usual axioms, propext, Classical.choice and Quot.sound.

**Who checked it.** Codex, an AI made by OpenAI, took the first version apart and proved a form as strong as this one in its own way. One Claude reader, who had no part in the writing, worked out every step on this page. The tail that stays and the idea of Theorem 1a came from that reader. A second reader worked Theorem 1a out as well. Theorem 1b is newer. Its first form had nine laws. One Claude reader, who had no part in the writing, worked that form out from the start and found no error in the proof. That reader named two of the things in the list of section 4. Another Claude reader, who read the page as a referee, asked for the remarks on how strong L8 and L9 are, and said that the motions of that time break L10. The form with ten laws and Theorem 1c are from 1 January 2027. One Claude reader, who had no part in them, worked out every new step from the start and found no error in the proofs. That reader and the one who read as a referee each saw that the motions of that version were the same all around one line, and that they broke the swirl law for such flows. So the small part M was changed, by an idea of the first of these readers, and that reader worked out the change as well. The writer and that reader each tested (3.23b) on a grid, with programs of their own, for n = 1, 2, 3. Theorem 1d is from the same day. One Claude reader, who had no part in it, worked out every step from the start, tested (3.44) and (3.46) by computer algebra, and found nothing that breaks the proof. Four repairs came from that reader: the limit for h_Z in Lemma 1, the start at rest outside a bounded region, the two laws at the end of step 6 that these histories break, and the limit on the slope, (3.57a). The reader missed the last one at first, and found it on a second look at the repairs and at the law for the helicity. Nobody has looked at the text again since those last repairs went in. Another Claude reader compared the Lean theorems in `AnyNumberOfZeros` and `NoSmallerPower` with this page and ran a program that looks for ways to cheat Lean. That reader also wrote `with_and_without`. Lean checks it, and no other independent reader has.

**Tested by calculation.** The sizes, the angle, the energy balance, the exact law of E and the first five steps of the ladder were tested with real whirls, with no zero, one, several, many, and with a Cantor set, and the second half of (3.8) for one whirl up to n = 24. Faults that we planted were found. A second program tests Theorem 1 and Theorem 1b together and is public: [navier-stokes-motions.py](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/checks/navier-stokes-motions.py). It builds the motions from the formulas on this page, with their sizes worked out exactly, and tests the laws on them. In L8 to L10 it leaves out the part that the angles have. It doesn’t test Theorem 1c, or L10 in the ending. A third program tested (3.30c), for three whirls of Gaussian form, with four lists of numbers and at ten times, from 0 until long after the whirls have run into each other. The left side over Mov(F^σ) is ε times a number that stays limited and settles. That program isn’t public. A fourth one follows the swirl of Theorem 1d through one round in time, by the heat equation of step 1, without the rings and with gentler switches than in the proof. The dent stays small, and it halves when K₁ is doubled. The room needed in (3.34) to (3.36) stays limited while the core gets 300 times smaller. It meets the energy balance to about a tenth of the loss or better, and without the transfer the balance fails, as it should. The reader’s own program, with switches as fast as those in the proof, shows the same until the core is 64 times smaller. Neither is public. The formula (3.44) was also compared with a direct sum over space. A test isn’t a proof.

**What nobody has checked.** No mathematician outside has read this page. We know the papers of Masuda (1967), Foias and Temam (1989), Katz and Pavlović (2005), Caffarelli, Kohn and Nirenberg (1982), Escauriaza, Seregin and Šverák (2003), Ladyzhenskaya, Prodi and Serrin, Beirão da Veiga (1995) and Scheffer (1985, 1987) only as other papers state them. That nobody proved Theorem 1, 1b, 1c or 1d before is the result of a search, and a search can miss things.

Written by Chris Bergstrom with significant help from Claude

---

END OF PART 7 of 14. The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-8.md
