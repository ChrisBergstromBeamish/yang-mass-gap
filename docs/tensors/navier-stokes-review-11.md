# Navier–Stokes, pages 13.5 to 13.5d, part 11 of 13

From page 13.5c (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-attempts.html), version 4 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-12.md

---

#### Where it stops

Navier–Stokes is of the second kind. It says how u changes, and it doesn’t write u out. Friction alone smooths every start. That says nothing about friction together with (u·∇)u and the pressure, since a breakdown can belong to the terms together and to none of them alone. In the pair, the way in was an amount that both terms together keep, and that turns two lines into one. To go the same way for Navier–Stokes in three directions you’d need such an amount for the whole equation, one that’s strong enough to control E. The amounts of section 1 aren’t.

### 8. Turn it into a fraction

A fraction is infinite where its bottom is 0 and its top isn’t. Can we write a flow as a fraction, and read the breakdown off the bottom?

**Theorem 8a ([`ZeroInTheDenominator.zero_in_the_denominator`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/ZeroInTheDenominator.lean)).** Let m ≥ 0 be a whole number and k, a real numbers. If x(0) = a and x′ = kx^{m+2} for 0 ≤ t ≤ T, then all that time

    x(t)^{m+1} (1 − (m+1) k a^{m+1} t) = a^{m+1}. (8.1)

If ka^{m+1} > 0, no such x lives through the time

    t* = 1/((m+1) k a^{m+1}). (8.2)

If ka^{m+1} ≤ 0, then |x(t)| ≤ |a| for as long as x lives.

*Proof.* Write D = 1 − (m+1)ka^{m+1}t and z = x^{m+1}D − a^{m+1}. Then z(0) = 0, and

    z′ = (m+1) x^m·k x^{m+2}·D − x^{m+1}·(m+1) k a^{m+1} = (m+1) k x^{m+1} z. (8.3)

So z is 0 all along, because its rate of change is a limited number times z. That’s (8.1). At t* the bottom D is 0 and the top a^{m+1} isn’t, so no value of x will do. If ka^{m+1} ≤ 0, then D ≥ 1 and |x|^{m+1} ≤ |a|^{m+1}. ∎

The same theorem says what a fraction can show in general. Let X^pD = A, with a top A and a bottom D that depend on t.

- Where D = 0 and A isn’t 0, X has no value. As t comes near a time where D goes to 0 and A goes to a number other than 0, |X| grows without limit.
- Over a closed stretch where D is never 0, and A and D have no jumps, X stays limited.
- Where A and D are both 0, the fraction says nothing. So cancel common factors first. That changes nothing where they aren’t 0.

For most laws all you have is “at most” or “at least”.

**Theorem 8b ([`AtMostAtLeast.at_most_and_at_least`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/AtMostAtLeast.lean)).** Let x ≥ 0, with any real k.

1. If x′ ≤ kx^{m+2}, then from every start s, for all later t,

    x(t)^{m+1} (1 − (m+1) k x(s)^{m+1} (t − s)) ≤ x(s)^{m+1}. (8.4) So before the bottom reaches 0, x^{m+1} is at most the top over the bottom.
2. If x′ ≥ kx^{m+2} and x(0) = a, then x(t)^{m+1}(1 − (m+1)ka^{m+1}t) ≥ a^{m+1}. If also ka^{m+1} > 0, no such x lives through t*, and one that lives up to t* grows without limit there.
3. “At most” can’t show a breakdown. For all k > 0 and a > 0 there are two different x from the start a with x′ ≤ kx^{m+2}: one never changes, and the other grows without limit at t*.
4. “At least” can’t show that x stays limited. Where the bottom isn’t negative, anything larger than x meets the same inequality with the bottom.

*The idea of the proof.* For the first two parts take z as in (8.3). While D ≥ 0, its rate of change is at most, or at least, (m+1)kx^{m+1}z. It starts at 0, so it can’t pass 0. For a later start, start the clock at s. The two in the third part are x = a and x = a(1 − (m+1)ka^{m+1}t)⁠^{−1/(m+1)}. The proof is in Lean.

| What you know, with X ≥ 0 and A ≥ 0 | The bottom reaches 0, the top doesn’t | The bottom stays above 0 |
|---|---|---|
| X^pD = A | X breaks down | X stays limited |
| X^pD ≥ A | X breaks down | Says nothing |
| X^pD ≤ A | Says nothing | X stays limited |

For a flow, (0.4) is the “at most” with x = E, m = 1 and k = c₁/ν³. So

    E(t)² ≤ E(0)² / (1 − 2c₁E(0)²t/ν³) for t < ν³/(2c₁E(0)²). (8.5)

There’s no zero before that time (Leray, 1934).

#### Where it stops

At that time the bottom reaches 0, and from there on (8.5) is silent. It never says that a zero comes. To decide the question this way you’d need one of two things: an “at most” whose bottom never reaches 0, and then every flow stays smooth, or an “at least” for one flow, and then that flow breaks down. We have neither. In computer calculations, motions have been found whose E grows at a rate that goes with E³ at one single moment (Lu and Doering, 2008; [Ayala and Protas, 2017](https://arxiv.org/abs/1605.05742)). In the flows that were followed it didn’t last.

### 9. How many zeros do two facts allow?

Forget the flow, and keep only two facts about E: it grows no faster than a fixed number times E³, by (0.4), and its total over time is limited, by (0.3). How many zeros do the two allow?

In this section x(t) ≥ 0 is just a number that changes in time, m ≥ 0 is a whole number, and k > 0. The two facts are

    x′ ≤ k x^{m+2}, ∫x dt ≤ B. (9.1)

For a flow, x = E, m = 1, k = c₁/ν³ and B = K(0)/(2ν). A zero is a time towards which x doesn’t stay limited. The first fact holds between the zeros. Nothing is asked at a zero itself.

**Theorem 9.**

1. With the power 1 there are no zeros. If x′ ≤ kx, then x(t) ≤ x(0)e^{kt}. And if x′ ≤ c|V|^qx, with another amount V(t), a whole number q and c ≥ 0, then x has a zero only where V doesn’t stay limited either ([`ThePowerOne.the_power_one`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/ThePowerOne.lean)).
2. The fact that would settle it. Let the first fact hold for 0 ≤ t < T. Then x stays limited before T if and only if the total of x^{m+1} does ([`TheFactsDoNotDecide.the_missing_fact`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TheFactsDoNotDecide.lean)).
3. The price of a zero. Let m ≥ 1. A smooth stretch of length ℓ that ends in a zero uses at least

    P(ℓ) = ((m+1)/m) ((m+1)k)^{−1/(m+1)} ℓ^{m/(m+1)} (9.2) of the total of x. With m = 1 that’s √(2ℓ/k). So if no stretch that ends in a zero is shorter than L, there are at most B/P(L) zeros that end a smooth stretch ([`WhatTwoFactsPermit.what_two_facts_permit`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/WhatTwoFactsPermit.lean)).
4. The two facts don’t settle it. Let m ≥ 1. With one and the same B, one x has no zero for all time, and another has infinitely many, all before one time ([`TheFactsDoNotDecide.the_facts_do_not_decide`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TheFactsDoNotDecide.lean)).
5. No smaller power will do. For every m ≥ 0 there’s one x with infinitely many zeros before the time 1 that obeys the first fact between them. For every q with 0 < q < m+1 the total of x^q, over all its stretches together, is finite. The total of x^{m+1} is infinite on every one of them ([`NoSmallerPower.no_smaller_power`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/NoSmallerPower.lean)).

All five are in Lean. They’re short enough to prove here too.

Part 1. The rate of change of x e^{−kt} is never above 0. If |V| ≤ C before T, then x′ ≤ cC^qx, and the same argument gives a limit on x.

Part 2. Let S(t) be the total of x^{m+1} from 0 to t. The first fact says x′ ≤ kx^{m+1}·x, so x e^{−kS} never rises, and

    x(t) ≤ x(0) e^{kS(t)}. (9.3)

So a limit on S is a limit on x. The other way: if x ≤ C, then S ≤ C^{m+1}T.

Part 3. Before a zero at T, (2.3) says (m+1)kx(t)^{m+1}(T − t) ≥ 1. So x(t) ≥ ((m+1)k(T − t))⁠^{−1/(m+1)}. Add that up over a stretch of length ℓ, and you get P(ℓ). It grows with ℓ, so n stretches no shorter than L use at least nP(L), and nP(L) ≤ B.

Parts 4 and 5. Between two times a < b put

    d = (t − a)(b − t)/(b − a), x = A d^{−1/(m+1)}, A^{m+1} = 1/((m+1)k). (9.4)

d is 0 at both ends, so x grows without limit towards both. d changes no faster than the time itself, |d′| ≤ 1. So the first fact holds:

    x′ = −(A/(m+1)) d^{−(m+2)/(m+1)} d′ ≤ (A/(m+1)) d^{−(m+2)/(m+1)} = kA^{m+1}·A d^{−(m+2)/(m+1)} = k x^{m+2}.

Now use 1/d = 1/(t − a) + 1/(b − t). Let 0 < q < m+1 and r = q/(m+1). Since r < 1, the power r of a sum is at most the sum of the powers. So x^q ≤ A^q[(t − a)⁠^{−r} + (b − t)⁠^{−r}], and

    ∫_a^b x^q dt ≤ 2A^q (b − a)^{1−r}/(1 − r). (9.5)

But x^{m+1} = A^{m+1}/d ≥ A^{m+1}/(b − t), and the total of that is infinite. Now put such stretches end to end, between the times 1 − 2^{−i}, with i = 0, 1, 2 and so on. Their lengths are ½, ¼, ⅛ and so on. The powers 1 − r of these have a finite sum, so by (9.5) all the stretches together have a finite total of x^q. That’s part 5. For m ≥ 1 we may take q = 1, and that’s the second fact. An x with no zero is 1/(1 + t)². Its total is never above 1. For B take the larger of the two totals. ∎

You can get exactly n zeros too, on paper. Start the clock in the middle of the first stretch. After the n-th zero go on with x = As^{−1/(m+1)}e^{−s}, where s is the time since. It only falls, so the first fact holds, and for m ≥ 1 its total is finite.

#### Where it stops

For Navier–Stokes m = 1. So the fact we have is a limit on the total of E, and the fact that would settle it is a limit on the total of E². That it would is known (it’s one case of the test of Ladyzhenskaya, Prodi and Serrin). One power of E in (0.4) would do as well: with E² in place of E³ we’d have m = 0, and by part 2 the limit from the energy would be enough. So would a shortest stretch, if all you ask is that the number is finite. Nobody has any of the three. And x here is only a number. A flow has to obey more than two facts. This section is the scalar forerunner of the theorem on How Many Zeros? The Proofs (page 13.5a in this file). There, real motions with div v = 0 take the place of x, seven laws take the place of the two facts, and the number is still open.

### 10. Solve a version with a speed limit, and switch back

A flow that breaks down has to pass every speed. So give the fluid a top speed C, solve that, and then let C grow without limit. Does that answer the question?

There are two kinds of switch. In the first, one law is written in two ways, by a change of variables that you can undo exactly. Whatever you prove in one form holds in the other. In the second there’s a whole list of laws, numbered k = 1, 2, 3, …, that come closer and closer to the one you want. The way back is a limit, and a limit can lose things. A speed limit is a switch of the second kind.

**Theorem 10a (what a limit keeps).** Let u₁, u₂, … be motions for 0 < t < T with div u_k = 0, and let them come to a motion u in the square: on every bounded region of place and time, the total of |u_k − u|² goes to 0. Let them obey Navier–Stokes better and better, in this sense: for every smooth φ(t, x) with div φ = 0 that is 0 outside such a region and near t = 0 and t = T,

    ∫∫ [u_k·φ_t + u_k·(u_k·∇)φ + ν u_k·∆φ] dx dt → 0. (10.1)

1. Then (10.1), with u in place of u_k, is exactly 0. Where u is smooth it obeys (0.1), with some pressure.
2. If |u_k| ≤ B with one number B for every k, then |u| ≤ B, except perhaps on places and times that add up to nothing.

*Proof.* The first and third terms in (10.1) are of the first degree in u_k, so they come to those of u, and so does div u_k = 0. For the second, the difference is at most the largest |∇φ| times the total of |u_k − u|(|u_k| + |u|) over the region. By the Cauchy–Schwarz inequality that goes to 0. Where u is smooth, move the derivatives from φ back to u. Then u_t + (u·∇)u − ν∆u adds up to 0 against every such φ, so it’s the slope of some −p. For the second part, pick out some of the u_k that come to u at almost every place and time. ∎

Coming to u only on average isn’t enough. sin(kx) goes to 0 on average as k grows, but its square goes to ½. So the products in a law can come back wrong. This does happen: in u_t + uu_x + d²u_{xxx} = 0 the motion ripples finer and finer as d goes to 0, and after a while its average no longer obeys the law without d (Lax and Levermore, 1983; Venakides, 1987).

And smoothness can get lost, even if every u_k is smooth for all time. Here’s an example that can be worked out exactly.

**Theorem 10b (Hopf, 1950, and Cole, 1951).** Let a > 0. The law u_t + uu_x = au_{xx} with the start u(0, x) = sin x has the solution, for all t > 0,

    u(t, x) = ∫ ((x − y)/t) e^{−Φ/(2a)}dy / ∫ e^{−Φ/(2a)}dy, Φ = (x − y)²/(2t) + 1 − cos y. (10.2)

It’s smooth, and |u| ≤ 1 for every a. But for every t > 1 its steepness at x = π grows without limit as a goes to 0.

*Proof.* Let ψ(t, x) be (4πat)⁠^{−1/2} times the bottom of (10.2). That’s the solution of the plain spreading law ψ_t = aψ_{xx} with the start e^{−(1 − cos x)/(2a)}. It’s smooth and above 0. Put h = −2a ln ψ. Then h_t = ah_{xx} − ½h_x². Differentiate by x, and u = h_x = −2aψ_x/ψ obeys the law. Its start is the slope of 1 − cos x, which is sin x. Working out ψ_x gives (10.2).

The speed. The slope of Φ in y is sin y − (x − y)/t, and ∫(sin y − (x − y)/t)e^{−Φ/(2a)}dy = 0. So u is also the average of sin y, with e^{−Φ/(2a)} saying how much each y matters. An average of sin y lies between −1 and 1.

The steepness. Write ⟨·⟩ for that average, and v = (x − y)/t. Differentiate (10.2) by x:

    u_x = 1/t − (⟨v²⟩ − ⟨v⟩²)/(2a). (10.3)

At x = π put y = π + z. Then Φ = z²/(2t) + 1 + cos z, the same for z and −z. So ⟨v⟩ = 0 and ⟨v²⟩ = ⟨z²⟩/t². For t > 1, Φ is least at two places ±z_*, with 0 < z_* < π and sin z_* = z_*/t. As a goes to 0 the average gathers at these two, so ⟨z²⟩ goes to z_*², and

    a u_x(t, π) → −z_*²/(2t²). (10.4)

The right side is below 0. So the steepness grows like a fixed number divided by a. ∎

At t = 2 that number is 0.449. Here is (10.2) worked out there:

| a | Largest speed at t = 2 | Steepness at x = π |
|---|---|---|
| 0.2 | 0.612 | 1.52 |
| 0.1 | 0.755 | 3.52 |
| 0.05 | 0.845 | 7.96 |
| 0.025 | 0.894 | 17.0 |
| 0.0125 | 0.919 | 35.0 |

The speed limit 1 doesn’t depend on a, so it comes back. The limit on the steepness depends on a, and it’s lost. In the end there’s a jump at x = π, from z_*/t down to −z_*/t. That’s what the law without friction does: u_t + uu_x = 0 from sin x has the steepness 1/(1 − t) at x = π, and breaks down at t = 1. So “every version is smooth for all time” says nothing about the law you wanted.

So here’s what a limit without C in it would give.

**Theorem 10c.** Let u be a flow of Navier–Stokes that’s smooth before T. Let u₁, u₂, … be motions that come to u in the square, as in Theorem 10a, and let |u_k| ≤ B for 0 < t < T, with one B for every k. Then T isn’t a zero of u.

*Proof.* By the second part of Theorem 10a, whose proof doesn’t use (10.1), |u| ≤ B. u is smooth, so that holds at every place before T. By (3.5), E(t) ≤ E(0) exp(B²t/(2ν)). ∎

#### Where it stops

Our own fluid (page 13.5b in this file) has a top speed, and it stays smooth for every C. Two things are missing on the way back. First, we haven’t proved that it comes to Navier–Stokes as C grows. For a relative of it that’s known: when the particles have no speed limit and settle at one constant rate, the averages, for some of the steps picked out in order, come to one of Leray’s flows ([Saint-Raymond, 2003](https://numdam.org/articles/10.1016/S0012-9593(03)00010-7/)). Second, and that’s the real gap, the only limit we have on the speed of our fluid is C itself. It grows without end on the way back, just like the steepness in the table, so nothing follows from it. It would take a limit on the speed with neither C nor the rate of the collisions in it. By Theorem 10c such a limit, together with the first step, would answer the official question. So it isn’t an easier one.

There’s another thing you can do with a top speed: add it to the original equation and leave it there. Then a fluid that keeps to it can’t break down. That’s on A Top Speed and a Smallest Size (page 13.5d in this file).

### 11. One idea we haven’t worked through

There’s no theorem in this section, because we haven’t worked this idea through. Multiply the difficult term (u·∇)u by something equal to 1, or use a Fourier transform on that term alone, or give a constant in the equation a complex value. Does the problem then look different? We don’t know, so we can’t say where this one stops. Only one thing is easy to see. If the factor is equal to 1 at every place and every time, then the equation is the same equation. It has the same flows, so the same starts break down, if any do. A factor like that can change how you write a flow, and so which estimates you see. It can’t change the answer.

### Appendix: for AI reviewers

This part is only for AI reviewers.

What is in Lean, and what is on paper. “In print” means that we use it and don’t prove it here.

| Section | In Lean | On paper, on this page | In print |
|---|---|---|---|
| Start | Nothing | (0.3) while the flow is smooth. (0.4) is proved on the page about the zeros | Leray’s flows, and (0.3) across zeros (1934) |
| 1 | The powers of the energy and of the squared spin: [`NavierStokesLimits.navier_stokes_limits`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/NavierStokesLimits.lean) | Theorem 1 | Which amounts a flow keeps; Kelvin; Green and Rivlin; Tao |
| 2 | [`ChainOfFrames.chain_of_frames`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/ChainOfFrames.lean), [`AtMostAtLeast.the_zero_is_never_earlier`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/AtMostAtLeast.lean) | (2.1) | Nothing |
| 3 | Nothing | Theorem 3, (3.5) | Carathéodory’s theorem; Beale, Kato and Majda; the smooth stretches of Leray’s flows |
| 4 | [`CannotGrowWithoutLimit.cannot_grow_without_limit`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/CannotGrowWithoutLimit.lean) | Theorems 4a and 4b, the tube | Nothing |
| 5 | Nothing | Lemma 5, Theorem 5, the example for the last clause of U3, U3 and U4 for flat fluids | U2 for Navier–Stokes; Escauriaza, Seregin and Šverák |
| 6 | [`InfinitelyDivisibleRelationships.infinitely_divisible_relationships`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/InfinitelyDivisibleRelationships.lean), [`InfinitelyDifferentiable.infinitely_differentiable`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/InfinitelyDifferentiable.lean), [`InfinitelyDivisibleOwnPowers.own_powers`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/InfinitelyDivisibleOwnPowers.lean), [`NavierStokesWorkedExample.navier_stokes_worked_example`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/NavierStokesWorkedExample.lean), [`NavierStokesConnected.connected_and_continuous`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/NavierStokesConnected.lean), [`NavierStokesLimits.navier_stokes_limits`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/NavierStokesLimits.lean) | Theorem 6a, a second time | Nothing |
| 7 | [`TermByTerm.term_by_term`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TermByTerm.lean), [`TermByTerm.not_term_by_term`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TermByTerm.lean), [`TermByTerm.amount_kept`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TermByTerm.lean), [`TermByTerm.comes_out`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TermByTerm.lean) | Theorem 7b, a second time | That friction alone smooths every start |
| 8 | [`ZeroInTheDenominator.zero_in_the_denominator`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/ZeroInTheDenominator.lean), [`AtMostAtLeast.at_most_and_at_least`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/AtMostAtLeast.lean) | Theorem 8a, a second time; (8.5) | The computer calculations |
| 9 | [`ThePowerOne.the_power_one`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/ThePowerOne.lean), [`WhatTwoFactsPermit.what_two_facts_permit`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/WhatTwoFactsPermit.lean), [`TheFactsDoNotDecide.the_facts_do_not_decide`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TheFactsDoNotDecide.lean), [`TheFactsDoNotDecide.the_missing_fact`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TheFactsDoNotDecide.lean), [`NoSmallerPower.no_smaller_power`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/NoSmallerPower.lean) | Theorem 9, a second time; exactly n zeros | Nothing |
| 10 | Nothing | Theorems 10a, 10b and 10c | The rippling law; Saint-Raymond |
| 11 | Nothing | The remark about a factor equal to 1 | Nothing |

**Who checked it.** A Claude reader who took no part in writing this page worked out every proof on it, compared the words of every theorem with the statement in Lean, and found no wrong step. The repairs that the reader asked for are in. (3.3), (7.3), (9.4), (9.5), (10.2) and the table in section 10 were also tested by calculation. A test isn’t a proof.

**Sources we haven’t read.** We read parts of Leray (1934) and Tao (2014). Most of the other papers named on this page we know only from papers that cite them, or as things that are generally known, and we didn’t open the originals. That includes the paper of Foias, Guillopé and Temam. The proof of Theorem 3 on this page and its constants are our own working.

How to read the Lean statements:

- They rest on Lean’s three usual axioms, `propext`, `Classical.choice` and `Quot.sound`, and on nothing else that’s left unproved.
- A total is given as a function whose rate of change is the amount added up. An amount that can’t be added up over space gets the value 0 in Lean. So the statements about the energy say something only where the sum exists.
- A rate of change that doesn’t exist gets the value 0 in Lean, and so does a largest speed that isn’t finite. So “obeys the law” in Lean also lets in some motions that aren’t smooth. For smooth flows the same proofs work, because the zoom keeps them smooth.
- In [`InfinitelyDivisibleOwnPowers.own_powers`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/InfinitelyDivisibleOwnPowers.lean) requirement 2 is asked only in the one number N. It’s not a statement that any flow is smooth.
- No Lean theorem on this page says anything about whether a flow of Navier–Stokes in three directions stays smooth.

No mathematician outside has read this page.

Written by Chris Bergstrom with significant help from Claude

---

END OF PART 11 of 13. The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-12.md
