# Navier–Stokes, pages 13.5 to 13.5e, part 10 of 14

From page 13.5c (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-attempts.html), version 5 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-11.md

---

Navier–Stokes · Proofs

## Eleven Ways In: The Math

We came at Navier–Stokes from eleven sides. Ten of them gave us something we can prove, one we haven’t worked through, and none of them settles the problem. Here’s each statement, its proof, and the step where it stops.

### Before you start

This page backs up “How we attacked it” in Ten Laws Can’t Settle Navier–Stokes. Here’s What’s Missing (page 13.5 in this file). Nothing here solves the problem, and nothing here shows that it can’t be solved. Much of it is old. Where we know who has a result, we name them. Where we name nobody, we’re not claiming that it’s ours alone.

The equation says how the velocity u of a fluid changes in time. p is the pressure, ν > 0 is the friction, and there’s no outside force:

    u_t + (u·∇)u + ∇p = ν∆u, div u = 0. (0.1)

We work in all of space, in three directions unless we say otherwise. A flow starts smooth and fades fast at large distance. Write ω = curl u for its spin, and

    K = ∫|u|²dx, E = ∫|∇u|²dx = ∫|ω|²dx, H₂ = ∫|∇²u|²dx = ∫|∆u|²dx. (0.2)

K is twice the energy. E is the squared spin, added up over space. We say that an amount is limited if it stays below some finite number. A zero is a time towards which E doesn’t stay limited: there 1/E² reaches 0. Up to its first zero a flow is smooth, and there’s only one from each start. After a zero, “the flow” means one of the flows that Leray built in 1934. Those are smooth except at times that add up to no time at all.

Three facts are used again and again. In them c₁ is one fixed number, the same for every flow and every friction:

    K′ = −2νE, so ∫₀^∞ E dt ≤ K(0)/(2ν), (0.3)

    E′ ≤ −νH₂ + (c₁/ν³) E³. (0.4)

Both hold while the flow is smooth. For (0.3) multiply (0.1) by 2u and add up: the terms with (u·∇)u and ∇p add up to 0, because div u = 0. The limit on the total in (0.3) holds across zeros too (Leray, 1934). (0.4) is proved on How Many Zeros? The Proofs (page 13.5a in this file). The third fact is the zoom. If u is a flow, then so is

    u_λ(t, x) = λ u(λ²t, λx) for every λ > 0: (0.5)

λ times the speed, 1/λ of the size, 1/λ² of the time.

A name in this type, such as [`TermByTerm.not_term_by_term`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TermByTerm.lean), is a theorem that Lean has checked. Lean is a program that checks proofs. For those we give the statement and the idea, and the proof is in Lean.

### 1. Can conservation stop a whirl from shrinking?

To break down, a flow has to squeeze its motion into less and less space. But it can’t make momentum or energy out of nothing. Doesn’t that stop it?

**Theorem 1.** Let u(x) be a smooth motion in d directions, not 0 everywhere, with div u = 0, that fades fast at large distance. For λ > 0 put u_λ(x) = λu(λx). It’s smooth again, with div u_λ = 0, its size is 1/λ of the size of u, and its largest speed is λ times the largest speed of u. Its other amounts are those of u times these powers of λ:

| Amount | In d directions | In three | Does a flow keep it? |
|---|---|---|---|
| Momentum, ∫u dx | λ^{1−d} | λ⁻² | Yes, up to the first zero, read as a limit over growing balls |
| Angular momentum, ∫x × u dx | λ^{−d} | λ⁻³ | Yes, in the same sense |
| Energy, ½∫\|u\|²dx | λ^{2−d} | λ⁻¹ | Only friction lowers it, by (0.3) |
| Helicity, ∫u·ω dx | three only | 1 | Without friction. With it, the rate of change is −2ν∫ω·curl ω dx |
| Circulation, the sum of u along a closed loop | 1 | 1 | Without friction, on every loop that moves with the flow (Kelvin) |
| Squared spin, E | λ^{4−d} | λ | No. In a flat fluid it never grows, see section 4 |

For motions like these the momentum is 0 from the start: with div u = 0 each part of the speed is u_i = div(x_iu), and that adds up to 0. So the first row can’t hold a whirl back at all.

So in three directions, for every number M there’s a λ for which the largest speed of u_λ is above M, while its momentum, its angular momentum and its energy are no larger than those of u and its helicity is the same. A limit on those four amounts puts no limit on the speed.

*Proof.* Put y = λx. Then dx = λ^{−d}dy, each u gives a factor λ, each x gives 1/λ, and each derivative gives λ. Momentum: λ·λ^{−d}. Angular momentum: λ⁻¹·λ·λ^{−d}. Energy: λ²·λ^{−d}. Helicity in three directions: λ·λ²·λ⁻³ = 1. Circulation: λ·λ⁻¹ = 1. Squared spin: (λ²)²·λ^{−d}. With d = 3 none of the first four powers is above 0, so λ ≥ 1 raises none of them, while the largest speed goes with λ. ∎

In numbers: half the size and twice the speed cost 2² × (½)³ = ½ of the energy and an eighth of the angular momentum.

There’s a way to say it without units. For a whirl of size r and speed s, the number Z = sr/ν compares the time friction needs to smooth it with the time it takes to turn over. Friction wins when Z is small. Put one fixed energy into the size r: then s²r^d is fixed, so

    Z goes with r^{1−d/2}. (1.1)

With one direction (for laws like u_t + uu_x = νu_{xx}) Z goes to 0 as the whirl shrinks, and friction wins. With two it stays the same. With three it grows without limit.

You could ask for more: that the energy balances in every region, for every reader who moves along at a steady speed. But that gives back the momentum balance, and so the equation itself (Green and Rivlin, 1964). It can’t rule out any flow of the equation.

#### Where it stops

In three directions every kept amount in the table gets smaller as the whirl shrinks, or stays the same. So conservation has enough for every size. It would take an amount that stays limited along each flow and that costs more at smaller sizes, and nobody has one. The energy balance and the general estimates that go with it can’t be enough: [Tao (2014)](https://arxiv.org/abs/1402.0290) built a law of motion that has them, and it breaks down. Theorem 1 is about motions at one moment. It doesn’t say that a flow really shrinks like that.

### 2. Is infinity just a bad frame of reference?

At a zero E is infinite. But whether something reads “infinite” can depend on how you read it. In y = 1/E² the infinity is an ordinary 0. So is a zero only a bad choice of frame?

Sometimes infinity is just that. Take x′ = kx² with k > 0 and a start above 0. In the frame y = 1/x it reads y′ = −k. So y is a straight line. It passes through 0, and x comes back from the other side with its sign switched. Now take x′ = kx³, the power that E has in (0.4). In y = 1/x² it’s a straight line again, y′ = −2k. But below 0 there’s no real x with 1/x² = y. The line goes on, and x doesn’t. For a flow, (0.4) gives

    y = 1/E², y′ = −2E′/E³ ≥ −2c₁/ν³. (2.1)

So y can’t fall faster than a fixed speed. E is never negative, so its sign can’t switch.

The second kind of frame is a new starting time. Let x(t) ≥ 0 change at most as fast as kx^{m+2}, with a whole number m ≥ 0. From a new start at the time s, all you know is x(s), and section 8 gives a limit on x(t) as long as

    (m+1) k x(s)^{m+1} (t − s) < 1. (2.2)

When that’s true we say that the frame s sees the time t. A chain of frames that reaches T is a finite list 0 = σ₀ ≤ σ₁ ≤ … ≤ σ_n < T in which each frame sees the next one and the last one sees T.

**Theorem 2 ([`ChainOfFrames.chain_of_frames`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/ChainOfFrames.lean)).** Let T > 0, and let x(t) ≥ 0 have a rate of change at every t with 0 ≤ t < T. In the first two parts that rate is at most kx^{m+2}, with any real k.

1. x stays limited before T if and only if some frame before T sees T, and if and only if a finite chain of frames reaches T.
2. If x doesn’t stay limited before T, then no frame sees T: at every s < T

    (m+1) k x(s)^{m+1} (T − s) ≥ 1, (2.3) and x grows without limit as t goes to T.
3. If the rate is exactly kx^{m+2}, from the start a, and ka^{m+1} isn’t 0, then every frame puts the breakdown at the same time: s + 1/((m+1)kx(s)^{m+1}) = 1/((m+1)ka^{m+1}). If ka^{m+1} > 0, no frame sees that time. If ka^{m+1} < 0, that time lies in the past.
4. If the rate is at least kx^{m+2}, with k > 0 and a > 0, then a later frame never puts it later.

And if the rate is at most kx^{m+2}, with k > 0 and x(s) > 0, a later frame never puts it earlier ([`AtMostAtLeast.the_zero_is_never_earlier`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/AtMostAtLeast.lean)).

*The idea of the proof.* If the frame s sees T, the bottom of the fraction in (8.4) stays above a fixed positive number from s to T, so x stays limited there. Before s it has no jump, so it’s limited there too. The other way: if x ≤ C before T, cut the time up to T into n + 1 equal steps, with n + 1 above (m+1)|k|C^{m+1}T. Then each step is short enough for (2.2), and that’s the chain. The second part is the first one read backwards. The third comes from the exact fraction (8.1), and the fourth from the same fraction with “at least”. The proof is in Lean.

For a flow take x = E, m = 1 and k = c₁/ν³. The frame s sees T if 2c₁E(s)²(T − s) < ν³. A flow has no zero up to T exactly when a finite chain of such frames reaches T.

#### Where it stops

Only the last frame of a chain does any work. To find one that sees T is the same task as to show that E stays limited before T. If there’s a zero at T, the times that the frames can see pile up at T and never get past it. (2.1) says how fast y can fall. It doesn’t put a floor under y. What’s needed is that floor: for each flow and each finite time, a number above 0 that y stays above. So frames tell you what a zero is, and not whether there is one.

### 3. Can we follow the particles through a zero?

If the largest speed goes to infinity, do the particles run off to infinity too? No. Each one travels a finite distance, and it has a definite place at the zero.

**Theorem 3 (Foias, Guillopé and Temam, 1981).** Take a flow whose K(0) and E(0) are finite, continued after a zero as one of Leray’s flows. For every time T, and for any number A > 0 with the unit of E,

    ∫₀^T max|u| dt ≤ (√2/π) (∫₀^T E dt)^{1/4} (∫₀^T H₂^{1/3} dt)^{3/4}, (3.1)

    ∫₀^T H₂^{1/3} dt ≤ [c₁K(0)/(2ν⁵) + 1/(νA)]^{1/3} [AT + K(0)/(2ν)]^{2/3}. (3.2)

So the total of the largest speed is finite, across every zero. A path with x′(t) = u(t, x(t)) has a finite length over a finite time, and no jump at a zero.

*Proof.* The largest speed at one moment. Let û be the Fourier transform of u, with u(x) = (2π)⁠^{−3/2}∫û(ξ)e^{iξ·x}dξ, so that E = ∫|ξ|²|û|²dξ and H₂ = ∫|ξ|⁴|û|²dξ. Split the sum at |ξ| = R and use the Cauchy–Schwarz inequality on each part:

    |u(x)| ≤ (2π)⁠^{−3/2} [(∫_{|ξ|<R} |ξ|⁻²dξ)^{1/2} E^{1/2} + (∫_{|ξ|>R} |ξ|⁻⁴dξ)^{1/2} H₂^{1/2}] = (2π)⁠^{−3/2} [(4πR)^{1/2} E^{1/2} + (4π/R)^{1/2} H₂^{1/2}].

With R = (H₂/E)^{1/2} the two parts are equal, and

    max|u| ≤ (√2/π) E^{1/4} H₂^{1/4}. (3.3)

One smooth stretch. Divide (0.4) by (A + E)². Since E³ ≤ E(A + E)², the rate of change of −1/(A + E) is at most −νH₂/(A + E)² + (c₁/ν³)E. Add that up over a smooth stretch from a to b:

    ν ∫_a^b H₂/(A + E)² dt ≤ (c₁/ν³) ∫_a^b E dt + 1/(A + E(b)) − 1/(A + E(a)).

All the stretches. If the stretch ends in a zero, E goes to infinity there by Theorem 2, so the term with E(b) is 0 and the last two terms together are at most 0. Only the last stretch, the one that T lies in, can add anything, and that’s at most 1/A. The smooth stretches can be put in a list, even if there are infinitely many, and the times outside them add up to no time. So with (0.3)

    ∫₀^T H₂/(A + E)² dt ≤ c₁K(0)/(2ν⁵) + 1/(νA). (3.4)

The totals. Write H₂^{1/3} = [H₂/(A + E)²]^{1/3} (A + E)^{2/3}. Hölder’s inequality with the exponents 3 and 3/2, then (3.4) and (0.3), give (3.2). Put (3.3) into the total of max|u|. Hölder’s inequality with the exponents 4 and 4/3 gives (3.1).

The paths. Between two times a particle moves no farther than the total of max|u| between them. That total is finite, so towards a zero the place of the particle settles. From there at least one path goes on, because at almost every time u has no jump in space and the total of max|u| is finite (Carathéodory’s theorem). ∎

#### Where it stops

A path without jumps isn’t a smooth flow. The speed can still go to infinity, only not for long, and before a first zero the total over time of the largest spin has no limit (Beale, Kato and Majda, 1984; they show it for a fluid without friction, and it holds with friction too). What would be enough is one more power of the speed. While the flow is smooth, multiply (0.1) by ∆u and add up. The pressure drops out, and

    E′ = −2νH₂ + 2∫(u·∇)u·∆u dx ≤ −2νH₂ + 2 max|u| E^{1/2}H₂^{1/2} ≤ (1/(2ν)) max|u|² E,

    E(t) ≤ E(0) exp( (1/(2ν)) ∫₀^t max|u|² ds ). (3.5)

So a limit on the total of max|u|² rules out a zero (known: Prodi, 1959, and Serrin, 1962). We have the total of max|u|. Under the zoom (0.5) the total of max|u| gets smaller by 1/λ, and the total of max|u|² stays the same. So the limit we have fades at small sizes, right where it’s needed.

### 4. Can a fixed amount be squeezed forever?

Take a fixed amount of something, such as spin. Can it be gathered into a smaller and smaller place without end, and what would stop it?

Two things together stop it: gathering has to cost something, and there has to be only so much of what it costs. And whenever there is a smallest size, there are two such things. That’s only a way of putting the question, and what matters is to find such an amount. In exact words:

**Theorem 4a.** Let r(t) > 0 be a size that a flow reaches at the time t, for 0 ≤ t < T. There’s a smallest size r₀ > 0 with r(t) ≥ r₀ all along, if and only if there are an amount X(t) that stays limited and a cost c(r) that grows without limit as r goes to 0, with X(t) ≥ c(r(t)) all along.

*Proof.* If X ≤ B, then c(r) > B for every r below some r₀, so r(t) never gets there. The other way: take X(t) = 1/r(t) and c(r) = 1/r. ∎

In a flat fluid that settles it. There the spin ω is one number at each place.

**Theorem 4b (the flat bound).** Take a smooth flat flow, and let W = ∫ω²dx be its squared spin at the start. If a disc of radius r holds the spin G = ∫ω dx at any time, then

    r ≥ |G|/√(πW). (4.1)

*Proof.* The cost: by the Cauchy–Schwarz inequality on the disc, G² ≤ πr² ∫ω²dx. So the squared spin is at least G²/(πr²), and it’s exactly that when the spin is even over the disc. The limit: in a flat flow ω_t + u·∇ω = ν∆ω. Multiply by 2ω and add up. The term with u gives 0 because div u = 0, so ∫ω²dx changes at the rate −2ν∫|∇ω|²dx, which is never above 0. So the squared spin never passes W. Put the two together. ∎

There’s also a general way to test which amounts could do this. Let Y stand for everything that an amount X depends on, and let a change of size by N > 0 multiply X = R(Y) by N^p, with p from 1, 2, 3, …, where R isn’t 0 everywhere. Let K ≥ 0 be another amount, one that the change multiplies by N^k, with a whole number k of either sign. There may be things Z that the change leaves alone. Say that K holds X if, for each value of Z, a limit on K puts one limit on X, for every Y with that value.

**Theorem 4c ([`CannotGrowWithoutLimit.cannot_grow_without_limit`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/CannotGrowWithoutLimit.lean)).**

1. Wherever X isn’t 0, it grows without limit as N does. So the relationship itself never holds X back.
2. K holds X if and only if k > 0 and |X|^k ≤ C K^p, with one number C for each value of Z.
3. If k ≤ 0, then from every Y with X not 0 the change by N takes X past every number, while K doesn’t grow.
4. If K has the same power as X, such as the size of X at its own start, then K holds X if and only if |X| ≤ C K.

*The idea of the proof.* Part 3: take N large; N^k is at most 1 and N^p grows. Part 2: by part 3, k has to be above 0. If K(Y) isn’t 0, choose N so that N^kK(Y) = 1. Then N^p|X| ≤ M, with M the limit that belongs to K ≤ 1, and the k-th power of that is |X|^k ≤ M^kK^p. If K(Y) = 0, every N is allowed, so X = 0. The proof is in Lean.

#### Where it stops

For the speed, p = 1. By Theorem 1 the energy has the power 2 − d. In three directions that’s −1, so by part 3 the energy can’t hold the speed. The squared spin has the power 1, and gathering does cost squared spin: a tube of radius r and length l that holds the spin G through each cross-section has at least G²l/(πr²) of it, by the same proof, slice by slice. But in three directions the flow can stretch a tube, and that raises E. So what fails is the limit. What friction gives is a limit over time, 2ν∫E dt ≤ K(0). A tube of the length r, that lasts for the time r²/ν, adds only about 2G²r/π to that total, and this goes to 0 with r. So gatherings of every size stay under it. It would take a limit on E at every moment, and that’s the official question.

### 5. Measure the flow in its own units

No unit is absolute. So measure a flow that breaks down in units of its own, chosen again at each moment so that its largest speed always reads 1. What does a breakdown look like then?

We do this for laws in general, and Navier–Stokes is one example. A law here is a rule for flows u(t, x) on all of space. A(t) is the largest reading of |u| at the time t. The law can have these properties:

- U1. It has no unit of its own. There are fixed numbers a, b > 0 such that, if u is a flow, so is λ^au(λ^bt, λx) for every λ > 0. So is the same flow, read from another place and another moment.
- U2. A controls the flow. A is limited on every closed stretch of time that the flow lives through, and the flow goes on past a moment if A stays limited up to it. And if flows with A ≤ 1 have been running for longer and longer, without end, then some of them, picked out in order, settle down to a flow of the same law, evenly on every bounded region of place and time.
- U3. There’s a quantity Q, added up over space from something that’s never negative. It reads the same in all units and from every place. Along each flow that starts with Q finite, it stays below a finite number. And it can’t jump up in the limit of U2: if Q ≤ B along all the flows, then Q ≤ B along their limit.
- U4. The only flow that has always been running, with |w| ≤ 1 and Q below a finite number, is rest: w = 0.

**Lemma 5.** Let a law have U1 and U2. If a flow with a finite A at the start breaks down, then the law has a flow w that has always been running: it’s defined for all s ≤ 0, with |w| ≤ 1 everywhere and |w(0, 0)| ≥ ½.

*Proof.* Let the flow break down at T. By U2, A isn’t limited before T, though it’s limited up to every earlier time. Let M_k be the largest value of A up to the time T − 1/k. M_k grows without limit. Choose a time t_k ≤ T − 1/k and a place x_k with |u(t_k, x_k)| ≥ ½M_k. Then t_k goes to T, because A is limited up to every earlier time. Choose λ_k with λ_k^aM_k = 1 and put

    w_k(s, y) = λ_k^a u(t_k + λ_k^bs, x_k + λ_ky). (5.1)

By U1 it’s a flow of the same law. At all s ≤ 0 it reads at most 1, and |w_k(0, 0)| ≥ ½. It has been running since s = −t_kM_k^{b/a}, which goes to −∞. By U2 some of these flows settle down to a flow w on all s ≤ 0, and both bounds carry over. ∎

So the infinite speed at a finite moment has turned into a finite speed and an infinite past. For Navier–Stokes this is known (Koch, Nadirashvili, Seregin and Šverák, 2009).

**Theorem 5 (closure).** Let a law have U1, U2, U3 and U4. Then no flow that starts with A and Q finite breaks down.

*Proof.* Suppose one did, and take w_k and w from the lemma. Q reads the same in all units and from every place, so along each w_k it’s below the same number as along u. It can’t jump up in the limit, so w has that limit too. By U4 w = 0. But |w(0, 0)| ≥ ½. ∎

There’s a second route, without Q. If rest is the only flow with |w| ≤ 1 that has always been running, then Lemma 5 alone rules out a breakdown.

The last clause of U3 is needed. Take the law whose flows are rest and u = 1/(T − t + m|x − y|²), for any place y and any m ≥ 0, as long as m(T − t) ≤ 1. U1 holds with a = b = 1, and U2 holds: a long past forces m towards 0. In d directions let Q add up u^d over the places where u has no slope. For m > 0 that’s one place, so Q = 0. A flow that has always been running needs m = 0, and then Q is infinite, unless it’s rest. So U4 holds and everything in U3 but the last clause. And these flows break down. The clause always holds when Q adds up a function of u alone that is never negative and has no jumps, as |u|² and |u|³ are (Fatou’s lemma).

A box with joined faces has a size, so U1 fails there as worded. State U1 and U2 for boxes of every size instead: the change of units takes a flow on one box to a flow on another, and flows on boxes that grow without end settle down to a flow on all of space. In the lemma the box, read in the flow’s own units, grows without end. The rest is the same, with U4 for all of space.

| Law | Flows with reading at most 1 that have always been running | Does it close? |
|---|---|---|
| u′ = −u³ | Only rest. Run back in time, every other one passes every number | Yes, by the second route |
| u′ = u² | w = 1/(1 − s) is one | No. And it does break down |
| u′ = 0 | Every constant | No. But it never breaks down: the conditions are enough, and they aren’t all needed |
| Navier–Stokes, flat | With finite energy, only rest | Yes, with the energy as Q |
| Navier–Stokes, three directions | The uniform streams. Whether there are others isn’t known | Open: U3 is missing |
| Our own fluid (page 13.5b in this file) | U1 fails: its law has a top speed and, with its friction, a time of its own, so it has a meter and a second of its own | Not by this theorem. It has its own proof |

The first three laws have no places in them. They only show the idea.

The flat proof. U1 holds with a = 1, b = 2, by (0.5). U2 is known (Leray, 1933 and 1934; for the limit of flows, Koch, Nadirashvili, Seregin and Šverák, 2009). For U3 take Q = K. In two directions it goes with λ^{2−d} = 1, it never grows, and it can’t jump up. For U4, let w have K ≤ B at every s ≤ 0. By (0.3) the total of 2νE over the whole past is at most B. So at some times, going back without end, E goes to 0. In a flat flow E never grows (section 4). So E = 0 at every time. No spin, div w = 0 and finite energy leave only w = 0. ∎

That a flat fluid stays smooth has been known since Leray (1933), and there’s a shorter proof: a limit on E is already enough. The example shows that the theorem works. It adds nothing about flat fluids.

#### Where it stops

In three directions U1 and U2 hold, with the limit taken in the class of the [2009 paper](https://arxiv.org/abs/0709.3599). The energy doesn’t read the same in all units: along w_k it’s M_k times that of u, which grows without limit, so it says nothing about w. The total of |u|³ does read the same in all units, and it gives U4 (Escauriaza, Seregin and Šverák, 2003). What nobody can show is that it stays below a finite number along every flow. For starts with finite energy and finite largest speed, that’s the same as no breakdown: if it stays finite the theorem applies, and in a smooth flow it’s at most max|u|·K. So the theorem names the gap exactly, and it isn’t a step across it. The second route needs two things: that the uniform streams are the only flows with |w| ≤ 1 that have always been running, which the authors of 2009 conjectured and proved only for flat flows and for some flows around an axis, and a reason to rule out the streams.

### 6. What does it take to go on forever?

Leave fluids aside for a moment. X depends on Y through a relationship X = F(Y). When can you divide it again and again, without end, and always find the same relationship?

Let Y be a real number. X may be a number or have many parts (any complete normed space will do). N is any real number except 0. We ask four things:

1. There’s something to divide: F isn’t 0 everywhere.
2. F can be differentiated as often as you like.
3. N comes out in front: F(NY) = c(N)F(Y), with a factor c(N) that doesn’t depend on Y. Nothing more is asked of c.
4. The dividing never ends: if F(Y) isn’t 0 and |D| > 1, then F(Y/D^k) is never 0, for k = 0, 1, 2, …, and it goes to 0 as k grows.

**Theorem 6a ([`InfinitelyDivisibleRelationships.infinitely_divisible_relationships`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/InfinitelyDivisibleRelationships.lean)).** F meets the four if and only if

    X = Y^pU, with p one of 1, 2, 3, … and U not 0. (6.1)

Then c(N) = N^p. The integral of a member, taken from 0, is a member. Its derivative is one too, except for X = YU, whose derivative U is a constant that’s left over.

*Proof.* That (6.1) meets the four is plain. The other way: F(1) isn’t 0, because otherwise F(N) = c(N)F(1) = 0 for every N but 0, and then everywhere, as F has no jump. Differentiate requirement 3 n times by Y:

    N^nF^{(n)}(NY) = c(N)F^{(n)}(Y). (6.2)

With N = ½ and q = 2^nc(½) this gives F^{(n)}(Y/2^k) = q^kF^{(n)}(Y). c(½) isn’t 0, since F(1) = c(½)F(2). So for a large enough n we have |q| > 1. As k grows the left side goes to F^{(n)}(0), and the right side grows without limit unless F^{(n)}(Y) = 0. So F^{(n)} = 0 everywhere. Let p + 1 be the first n for which this is so. Then F^{(p)} is a constant and not 0, and (6.2) with n = p says c(N) = N^p. So F(N) = N^pF(1), which is (6.1) with U = F(1). With p = 0, F would be a constant, and requirement 4 rules that out. ∎

This is close to what has long been known about homogeneous functions. The point is that nothing was asked of the factor c(N), and it comes out as a whole power.

Requirement 2 can be tested without derivatives. Call the n-th change of F with the step h the change of the change of the change, n times. Order n is limited if, on every bounded range of Y, the n-th change is at most a fixed number times |h|^n for all small h. Then F can be differentiated as often as you like if and only if every order 1, 2, 3, … is limited ([`InfinitelyDifferentiable.infinitely_differentiable`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/InfinitelyDifferentiable.lean)).

Most relationships depend on many things at once. Let Y stand for all of them, numbers or whole functions, and let the change by N give each thing its own whole power of N, above 0, 0 or below. A part of a relationship has the power m if the change multiplies it by N^m. Multiply two parts, and their powers add. Differentiate by a thing, and its power is taken away.

**Theorem 6b ([`InfinitelyDivisibleOwnPowers.own_powers`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/InfinitelyDivisibleOwnPowers.lean)).** Let R(Y) be a sum of parts, each with its own power. Then N comes out in front of R, with any factor at all, if and only if all the parts that don’t cancel have the same power. R meets the four requirements if and only if, besides, R isn’t 0 everywhere and that power is 1, 2, 3 or a larger whole number. And then Y obeys the law R(Y) = 0 exactly when the changed Y does.

*The idea of the proof.* Change by 2 again and again. A part with the power m is multiplied by 2^m each time, so parts with different powers grow apart, and they can’t cancel each other. The proof is in Lean. Read the second sentence with care: here requirements 2 and 4 are asked of R only as a relationship in the one number N.

**Theorem 6c ([`NavierStokesWorkedExample.navier_stokes_worked_example`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/NavierStokesWorkedExample.lean)).** Let the change by N multiply speeds by N^α, distances by N^{−β}, times by N^{−γ} and the pressure by N^π, with whole numbers α, β, γ and π of either sign, and let it leave the friction alone. In any number of directions, the terms of the law have these powers:

| Term | Power | With α = β = 1, γ = π = 2 |
|---|---|---|
| u_t | α + γ | 3 |
| (u·∇)u | 2α + β | 3 |
| ∇p | π + β | 3 |
| −ν∆u | α + 2β | 3 |
| div u, the other line of the law | | 2 |

The four are the same exactly when α = β, γ = 2β and π = 2β. So the change isn’t chosen. The law fixes it, up to writing N^β as another N. With it, both lines of the law meet the four requirements, and a flow obeys the law exactly when the changed flow does: that’s the zoom (0.5), which Leray used in 1934. Add a number B, not 0, that N leaves alone, and no factor comes out at all.

Two more facts about the law, both in Lean:

- Any two flows are joined ([`NavierStokesConnected.connected_and_continuous`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/NavierStokesConnected.lean)). Take all flows without jumps that obey the law at every time after the start. From each of them the zoom, with N going from 1 down to 0, leads without a jump to rest, read evenly on every bounded region of place and time, and every flow on the way obeys the law. So rest joins any two of them. The energy doesn’t come along: in three directions it’s 1/N of what it was, and that grows without limit on the way.
- What could hold the speed ([`NavierStokesLimits.navier_stokes_limits`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/NavierStokesLimits.lean)). In d directions the energy, and the energy lost to friction since the start, have the power 2 − d. So with two directions or more, neither of them holds the speed by itself: from any flow, at any time t ≥ 0 and any place where a speed isn’t 0, the zoom leads to a flow with no more of either and with a speed above any number you name. The number (energy at the start) × (largest speed at the start)^{d−2} doesn’t change with N. So the start holds the speed, for each value of that number, exactly when the speed is never more than C times the largest speed at the start, with one C for each value.

#### Where it stops

All this is about the equation, and not about its flows. That the equation meets the four requirements says that it looks the same at every size, so it names no smallest size. It doesn’t say that a flow goes there. Two laws show the difference: s′ = s² and s′ = −s². Both let N come out in front in the same way. From s = 1 the first passes every number at t = 1, and the second goes on forever. For a flow, requirement 2 asks that it can be differentiated as often as you like, at every place and for all time. That’s the prize question itself. And if the C in the last fact exists for every value, then no flow breaks down. So nobody knows whether it does.

### 7. One term at a time?

The equation is a sum of terms. Can you check each term alone, and be done?

For a formula that writes X out, yes. **Theorem 7a ([`TermByTerm.term_by_term`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TermByTerm.lean)).** Let X = R(Y) be a sum of finitely many terms that all have the same power p of N, with p one of 1, 2, 3, …, and let the sum not be 0 everywhere. Then the sum meets the four requirements, read as in Theorem 6b. If each term can be differentiated n times, or as often as you like, so can the sum.

For a formula that only says how X changes, no. **Theorem 7b ([`TermByTerm.not_term_by_term`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TermByTerm.lean)).** Take a whole number n ≥ 0 and numbers k, l, and the pair

    x′ = k x y^{n+1}, y′ = l x^{n+1} y, x(0) = a, y(0) = b, with l a^{n+1} = k b^{n+1} > 0. (7.1)

1. With the first term alone, l replaced by 0, there’s a solution for all time, as smooth as you like.
2. With the second term alone, k replaced by 0, there is one too.
3. With both, no solution lives through the time T = 1/((n+1) l a^{n+1}).

The simplest example has k = l = a = b = 1.

*Proof.* With the first term alone y = b never changes, and x = a exp(kb^{n+1}t). With the second alone x = a, and y = b exp(la^{n+1}t). Neither ever reaches infinity. With both,

    (l x^{n+1} − k y^{n+1})′ = (n+1) l x^n·k x y^{n+1} − (n+1) k y^n·l x^{n+1} y = 0. (7.2)

So lx^{n+1} − ky^{n+1} keeps its value, which is 0 at the start. Then ky^{n+1} = lx^{n+1} all along, and the first line of the pair becomes x′ = lx^{n+2}. By (8.1)

    x^{n+1} (1 − (n+1) l a^{n+1} t) = a^{n+1}. (7.3)

At t = T the bracket is 0 and the right side isn’t. So no solution gets there. ∎

Zooming can’t tell the three laws apart: x and y times N, time times N^{−(n+1)}, takes solutions of each of them to solutions again, for as long as they live. In Lean this is stated for solutions that live for all time ([`TermByTerm.comes_out`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TermByTerm.lean)). The working is the same at each single time.

---

END OF PART 10 of 14. The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-11.md
