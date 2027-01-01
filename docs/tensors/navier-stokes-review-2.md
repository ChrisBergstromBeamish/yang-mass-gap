# Navier–Stokes, pages 13.5 to 13.5e, part 2 of 14

From page 13.5 (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-unsolved.html), version 5 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-3.md

---

#### So where should you look?

Put one of our motions into the equation, with the pressure that belongs to it, and something is left over: a push R. It isn’t small. Our motions are fast, and R is about as large as the term (u·∇)u itself. But the laws can’t see it:

    ∫ R·u dx = 0,     ∫ R·∆u dx = 0,    at every moment between zeros

It does no net work, and it adds nothing to E. So what does a real flow do that our motions don’t?

- **The flow itself brings the energy.** In a real flow energy gets from place to place by friction and with the fluid: the moving fluid and its pressure bring it, and the equation says exactly how much. In our stronger theorem, friction aside, no more crosses a place than a fluid that fast could bring. But the fluid isn’t what brings it. The whirl goes round and round, and the energy gets inwards across it. The same goes for the spin and the momentum.
- **Its fastest spin grows only by being stretched, right where it is.** In the large whirl of the stronger theorem it grows where nothing is stretched. Laws 3 and 10 don’t see that, and a larger A doesn’t repair it.
- **Around a circle without spin, only friction changes how fast it goes round.** Pressure can’t: all the way round, it pushes as much backwards as forwards. That’s the law of Kelvin and Helmholtz, with friction. The large whirl has a circle without spin, and at times something else still pushes the fluid along it. We don’t know if other motions could keep this law and the one before it as well.
- **It balances the energy of each direction by itself.** The total of u₃² changes only by friction and by pressure, and the same goes for the other two directions. For ours we only made sure of the three together, and that’s law 2.
- **It’s analytic,** once it has started. Know all of its motion in one small region at one moment, and you know it everywhere at that moment. Ours aren’t like that.
- **It keeps the exact balances of all the levels H_n at once.** We can meet as many of them as you like, together with all ten laws. With the laws place by place we have only the first one, law 3. We don’t know about all of them.
- **It’s tied to its start.** As long as it’s smooth, one start has one flow. Ours part while they’re still smooth. And in a real flow a small change at the start makes a small change soon after. Our laws speak about one motion at a time.

So these limits on how much can move don’t rule out a zero, even at every single place. **Whoever wants to prove that there’s never a zero has to use something that our motions break:** that the fluid itself brings the energy, say, or that the fastest spin grows only where it’s stretched, and not just how much there is or how fast it could move. People have got a lot out of the way the energy takes. Caffarelli, Kohn and Nirenberg used it in 1982, as an inequality, to show that the breakdowns of a flow can fill only very little of space and time. As an inequality it isn’t enough either: Scheffer showed that.

#### Who showed what

What’s new here and what isn’t stands at the top of this page. This is the longer version. Handing energy from copy to copy goes back to models like the one of [Katz and Pavlović (2005)](https://doi.org/10.1090/S0002-9947-04-03532-9).

**Who showed what: the table**

| Who | What they have | What it keeps | Breakdown times |
|---|---|---|---|
| [Leray, 1934](https://arxiv.org/abs/1604.02484) | Amounts in time, without a motion | His own relations between them | One |
| Scheffer, 1985 and 1987; [Ożański, 2019](https://arxiv.org/abs/1809.02109) | Motions with the true pressure | The energy balance at every place, as an inequality | One, at one point or at a Cantor set of points |
| [Tao, 2014](https://arxiv.org/abs/1402.0290) | A solution of a changed equation, with one term averaged | The exact energy balance, the usual estimates on the size of that term, momentum and angular momentum, and helicity too if you want it | One |
| [Miller, 2019](https://arxiv.org/abs/1910.05415) | A solution of another changed equation | Law 3 | One |
| [Buckmaster and Vicol, 2019](https://arxiv.org/abs/1709.10033); [Buckmaster, Colombo and Vicol, 2022](https://arxiv.org/abs/1809.00600) | Two solutions of the true equation, read through averages, from one start | Not the energy balance | In the second paper, a small set of times |
| [Albritton, Brué and Colombo, 2022](https://arxiv.org/abs/2112.03116) | Two of Leray’s solutions of the true equation, with one and the same outside force, both starting from rest | The equation with a force, and the energy inequality | None after the start |
| [Galdi and Gazzola, 2026](https://arxiv.org/abs/2606.15189) | A solution of the true equation with an outside force | The equation and the energy balance, with a force that does work | Infinitely many |
| **This page** | Motions by a formula. They solve no equation that we know of | Ten laws at once, with the energy balance and law 3 exact. On top of that either laws 8 to 10 at every single place, or the exact balances of as many more levels as you like, up to any finite time | **None, any number, infinitely many, all from one start** |

Tao’s result is the closest to ours, and Tao drew the conclusion first: whoever wants to prove that every flow stays smooth has to use more than the energy balance and the usual estimates. And Scheffer’s motions keep something that ours don’t: their energy takes the true way, with the true pressure, and only the amount is an inequality.

### 6. The missing fact

**Is the total of E² over time limited?** That’s all of it. For any flow that’s smooth before T:

    no zero at T   ⟺   ∫₀^T E² dt is limited

That much was known. It’s one case of the test of Ladyzhenskaya, Prodi and Serrin, with u in L⁴ over time and L⁶ over space. It was known, too, that you can get by with a little less: [Montgomery-Smith showed in 2005](https://arxiv.org/abs/math/0301207) that you can divide by one logarithm, and that gives the fourth row of the table below.

We wanted to know where the line is. Divide E² by ln(1+E), and it’s enough. Divide by that twice, and it isn’t. When E is a million, that’s the difference between dividing by 14 and dividing by 191. For amounts made from E alone, and for what the ten laws can tell you, there’s an exact answer.

| A limit on the total of | Do we have it? | Added to the laws, would it settle the question? |
|---|---|---|
| E | Yes, by law 2. | No. Infinitely many zeros can hide under it. |
| E^q, with q between 1 and 2 | No. [Nobody has found one.](https://arxiv.org/abs/2412.13066) | No, for every such q. |
| E²/(ln(1+E))² | No. | No. |
| E²/ln(1+E) | No. | **Yes. There would be no zeros.** |
| E² | No. | **Yes. There would be no zeros.** |

The red line is where “not enough” turns into “enough”. A limit means here that the total over every finite time is finite. (E has a unit. Read it in any unit you like: that changes the totals, but not which of them are finite.)

**Theorem.** Let w(E) be any function that’s never below 0 and doesn’t fall as E grows. Suppose you knew that its total over every finite time, ∫w(E)dt, is finite. Together with the ten laws,

    that rules out every zero   ⟺   ∫₁^∞ w(s)/s³ ds = ∞

“Enough” is the price of a zero from section 4, and it holds for the true flows of the equation too. “Not enough” uses the motions of section 5, with zeros so close together that the total stays finite. (The line stays where it is if laws 8 to 10 hold place by place.) So that half is about the laws. With the equation itself, somebody may do more with a smaller limit.

#### Why the laws don’t reach it

Take a flow and look at it N times finer: N times the speed, 1/N of the size, 1/N² of the time. It’s a solution again. Its spin is N² times as large in 1/N³ of the space, so E = ∫|ω|² dx becomes N times as large. And the two totals behave differently:

    ∫E dt → (1/N) ∫E dt,     ∫E² dt → ∫E² dt

The total we have a limit on gets cheaper at every finer size. The total we need costs the same at every size. A flow that breaks down does it by getting finer and finer, and that’s just where our limit fades away. ([Tao explained this in an essay in 2007.](https://terrytao.wordpress.com/2007/03/18/why-global-regularity-for-navier-stokes-is-hard/))

And this one is about the equation itself: no formula made from the friction, the time, and the energy, momentum, angular momentum and helicity at the start can limit the total of E² for all flows. We prove that too: it’s Theorem 5 of A Top Speed and a Smallest Size (page 13.5d in this file).

You can say it with stretching, too. What’s known is that stretching, after friction has taken its part, makes E grow no faster than a fixed number times E³. If that were c E², with one c that depends only on the friction and the start, there would be no zeros. Everything hangs on that one power of E. And at a single moment nothing better than E³ is true. So you’d have to use where the flow came from.

#### Two laws that would be enough: a top speed and a smallest size

The equation has one constant in it, the friction ν. From that alone you can’t make a speed or a length. So the equation has no top speed and no smallest size built in, and neither do the ten laws. But nature has a top speed and a grain, and they’re behind the two great theories of modern physics. Nothing moves faster than light, and that leads to relativity. Nature comes in grains, set by Planck’s constant, and that leads to quantum physics.

**Add a top speed.** Let C be the speed of light, and suppose that no part of the fluid moves faster. Then

    **E + (C²/4ν²) K   never goes up**

Here’s the whole proof. Add up by parts, and S is also ∫(u·∇)u·∆u. If |u| ≤ C everywhere, that’s at most C √E √H₂, by the inequality of Cauchy and Schwarz. So law 3 gives

    E′ ≤ −2νH₂ + 2C √E √H₂ ≤ (C²/2ν) E

The second step holds whatever H₂ is, because the middle is largest at √H₂ = C√E/2ν. Law 2 gives (C²/4ν²) K′ = −(C²/2ν) E. Add the two, and the sum can’t go up. So E never gets above E(0) + (C²/4ν²) K(0). A breakdown needs E to pass every number, so there isn’t one. That’s all, and it holds in all of space: no box, no walls, and no limit on how large the whirls can be. The energy has to be finite, and it is.

So spin costs a flow energy, at least at a fixed price, and there’s only so much energy. With law 2 that gives the missing limit, with a number:

    ∫₀^∞ E² dt ≤ ( E(0) + (C²/4ν²) K(0) ) · K(0)/(2ν)

**Or add a smallest size.** √(K/E) is a length: the typical size of the flow’s whirls. Suppose it never falls below some size ℓ above 0. Then the energy balance does the rest alone:

    ∫₀^∞ E² dt ≤ K(0)²/(4νℓ²)

Is that assuming the answer? For one flow it comes to the same thing in the end, and we prove that below. But it’s another kind of statement. A top speed is something you can measure, and it says nothing about spin. The proof shows what the spin costs, and it gives a number. And the equation isn’t changed: both results are about its own flows, the ones that keep to the limit. Any top speed will do, and any ℓ above 0. We use the speed of light because that’s the one nature has. Planck’s constant alone isn’t a length, and we haven’t derived how large the smallest size is.

**And it’s exactly what’s missing.** Given the laws, a flow that isn’t at rest stays smooth for all time if and only if it has a top speed of its own, and if and only if it has a smallest size of its own. And it has those if and only if its total of E² is finite. So the missing fact, a top speed and a smallest size are three names for one thing. The proofs are short. (page 13.5d in this file)

[Picture: A line of speeds: a river, a bullet, and far to the right the speed of light. A breakdown would have to pass all of them, and every speed beyond.]

Going to the right, the speed gets ten times larger again and again. Where would a breakdown have to be? Beyond the speed of light, and below every size.

The equation lets a flow pass C. Nobody knows if one can pass every speed in a finite time. That’s the prize problem.

#### So is it undecidable?

**From the ten laws, yes. Add a top speed or a smallest size, and it’s decided: the fluid stays smooth. From the equation itself, nobody knows.**

“Undecidable” means here that what you ask for allows both answers from one and the same start. A logician would say that the answer is independent of it, the way the parallel postulate is independent of Euclid’s other axioms. The word says nothing about what a computer can find out.

| What you ask for | Does the fluid stay smooth? | And with a top speed or a smallest size added |
|---|---|---|
| The ten laws, with laws 8 to 10 for the whole fluid or place by place | **Undecidable** | **Yes** |
| The equation without the energy balance, in a box, read through averages | **Undecidable** | **Yes** |
| The equation and the energy balance | **Open.** That’s the prize problem | **Yes** |

(The last column is about motions that do keep to the limit.) The proofs are Theorems 1, 2, 4 and 6 of A Top Speed and a Smallest Size (page 13.5d in this file).

**The first row** is section 5, from the starts we built there. Without the extra information the laws allow both answers. With it they allow one. (From a slow enough start the laws alone already say yes.)

**The second row** rests on a theorem of Buckmaster, Colombo and Vicol (2022). If you don’t insist on the energy balance, the equation allows motions that get energy from nothing. From every smooth start there’s one that doesn’t stay smooth, and from a slow enough start there’s also one that does. With a top speed or a smallest size at most one motion is left from each start, and it’s smooth. (The box has joined faces, and the fluid in it doesn’t drift.)

**The third row** is the prize problem, and in this sense it isn’t undecidable. Each start has one answer, yes or no. Nobody knows the answer for every start, or whether it can be proved. We haven’t shown that it can’t.

**A top speed is no shortcut, though.** Whoever proves that every fluid stays smooth has proved that every fluid that isn’t at rest has a top speed and a smallest size of its own. So proving that every flow has one is as hard as the prize problem, because it is the prize problem.

### 7. Eleven ways we attacked it

We didn’t start with the theorem. We came at the problem from eleven sides. Ten of them gave us something true, and each of the ten stopped at a place we can point to. The eleventh we haven’t worked through. The statements and proofs are in Eleven Ways In: The Math (page 13.5c in this file).

#### 1. Can conservation stop a whirl from shrinking?

Halve the size of a whirl and double its speed, and its energy is 2² × (½)³ = ½ of what it was. So a breakdown gets cheaper as it goes. **Where it stops:** right there. That one line killed our first idea, and it’s what drives the proof in section 5.

#### 2. Is infinity just a bad frame of reference?

Sometimes it is. In the frame y = 1/E² infinity is an ordinary point, and each new starting time gives you a new frame that never sees less far. Take any amount that grows no faster than law 4 lets E grow. We proved in Lean that it stays limited up to T exactly when a **finite chain of such frames** reaches T. **Where it stops:** if there’s a zero at T, the frames pile up before it and never get past. So frames tell you what a zero is. They don’t tell you if there is one.

#### 3. Can we follow the particles through a zero?

Yes. The laws limit the total of the largest speed over time, even across a zero. So in any finite time every path has a finite length, and it has no jumps. (Foias, Guillopé and Temam, 1981 and 1985.) **Where it stops:** a path without jumps isn’t a smooth flow.

#### 4. Can a fixed amount be squeezed forever?

Two things together forbid it: squeezing has to need more and more of something, and there has to be only so much of it. To hold a fixed amount of spin G above 0 inside the radius r, a flat fluid needs a squared spin of at least G²/(πr²). There the total W of the squared spin never grows, so there’s a smallest size, r ≥ G/√(πW). **Where it stops:** in three directions stretching can raise W, and then nothing limits it. That’s the missing fact again.

#### 5. Measure the flow in its own units

Suppose a flow breaks down. Zoom in at each moment so that its largest speed always reads 1. In the limit you get a flow that has **always been running**, never goes faster than 1, and isn’t at rest. (That’s known: Koch, Nadirashvili, Seregin and Šverák, 2009.) If you can show that what the limit keeps of the first flow rules that out, there’s no breakdown. In a flat fluid that works, because the energy reads the same at every size, and it gives a proof. **Where it stops:** in three directions it’s the total of the speed cubed that reads the same at every size, and nobody has a limit on that.

#### 6. What does it take to go on forever?

Which relationships can be divided again and again without end, and look the same at every size? We wrote down four things that asks for, and proved in Lean that exactly one family has all four. The Navier–Stokes equation passes. **Where it stops:** that’s about the equation. It doesn’t say that its solutions are smooth.

#### 7. Check it one term at a time?

That fails, and two lines prove it. Take, with k and l above 0,

    x′ = k x y^{n+1},    y′ = l x^{n+1} y

Leave out either term, and every solution lives forever. Keep both, and some reach infinity in a finite time. **Where it stops:** a breakdown can belong to the terms together and to none of them alone. That’s in Lean too, for every n.

#### 8. Turn it into a fraction and look for a zero at the bottom

Some equations you can solve, and then you read the breakdown off the bottom of a fraction. For Navier–Stokes law 4 gives a fraction like that too, with “at most” in place of “equals”. **Where it stops:** that’s the earliest time a zero could come. After it the formula says nothing. Of the two, only an “at least” could prove a breakdown, and we don’t have one.

#### 9. Solve a version with a speed limit, and switch back

A flow that breaks down has to pass every speed. So we gave the fluid a speed limit, solved that, and tried to come back by letting the limit go to infinity. The first half worked, and it’s section 8. **Where it stops:** on the way back you can lose what you proved. The equation u_t + uu_x = au_{xx} shows how. Start it from sin x. For every a above 0 it’s smooth forever. But as a goes to 0 it gets steeper and steeper, and the limit has a jump.

#### 10. Ask only how many

Chris’s last question was the simplest: forget the flow, and ask how many zeros the numbers allow. Take an amount x that’s never below 0, has a limited total, and grows no faster than a fixed number times x³, as E does by law 4. It can have no zero, infinitely many, or any number in between. It has none exactly when the total of x² is limited. That’s in Lean. **Where it stops:** it’s about numbers, not motions. But it told us what to look for in space, and it became the theorem in section 5.

#### 11. One we haven’t worked through

Write the difficult term in another way, as a Fourier transform or with a complex constant, and see if something cancels. We don’t know if it leads anywhere.

### 8. The fluid we could solve

We built a fluid out of particles. Each one moves slower than light. When particles meet, they settle toward a local balance that keeps their number, their energy and their momentum. In form it’s a textbook model, the one of Anderson and Witting (1974), and it isn’t Navier–Stokes.

**Theorem, in plain words.** Start the particles off smoothly, with very few very fast ones. Put a ceiling on how often they meet, and let them meet far less often where the fluid gets thin: the rate has to fade faster than every power of the density. Then there’s exactly one future, and the population of particles stays smooth for all time. Number, energy and momentum are conserved exactly, and no particle reaches the speed of light.

In a box with joined faces that gives a statement like the prize problem’s, for our fluid: if there’s fluid everywhere at the start and the particles start in local balance, the velocity and the pressure stay smooth for all time. Three things differ from the official statement. The starting velocity has to stay below the speed of light, our fluid’s density can change, and its friction is what the particles carry, not a formula in the velocity.

**The step that carries the proof.** The danger is the local balance itself. It’s built from sums over all the particles, and nothing obvious keeps it from making too many fast ones, least of all in a fast and thin fluid. We showed that something does, with a number that doesn’t depend on the fluid at all. So the number of very fast particles stays limited at every time, and the rest of the proof builds on that. For an older model without a speed limit a bound of this kind has long been known ([Perthame and Pulvirenti, 1993](https://doi.org/10.1007/BF00383223)).

**For experts: the equation, the theorem and the key estimate**

A particle has an energy e and a momentum p with e² = E₀² + C²|p|², so its velocity v = C²p/e never reaches the speed of light C. The equation is

    ∂_t g + v·∇g = (ε/e) ν(n) (g* − g)

g says how many particles there are at each place with each momentum. g* is the local balance, ε is the energy that a reader moving with the fluid reads, and ν(n) is how often particles meet at the density n. (Here ν(n) is a rate and E₀ is an energy. They aren’t the ν and the E of the sections above.)

**Theorem.** Put the fluid in all of space, or in a box with joined faces, with no outside force. Take any smooth start that, with all its derivatives, fades faster than every power of the momentum. Take a rate ν(n) that has a ceiling, is smooth, and fades, with all its derivatives, faster than every power of n where the fluid gets thin. Then there’s exactly one solution, g is smooth for all time, and number, energy and momentum are conserved exactly. (The velocity of the fluid need not be smooth where fluid meets empty space.)

**The key estimate.** With X = e/E₀ and any k above 4,

    X^k (ε/e) g* ≤ C_k · max(X^k g),   C_k = 8^{k−1} k^k exp(2−k) (k−1)/(k−4)

C_k depends on k and on nothing else.

**What keeps it smooth is the particles.** It works even if they never meet, because then each one just goes on in a straight line. We haven’t shown that the speed limit is needed. And it doesn’t work with every rate: if the particles meet equally often everywhere, some starts that touch empty space go wrong at once. So yes, we chose a rate that works. The whole proof is here (page 13.5b in this file), and this is where the speed of light and Planck’s constant go into it (page 13.5d in this file).

#### And what if you don’t want to choose?

In that fluid we chose how often particles meet. And it’s infinitely fine: it says how many particles there are at each place, and not which ones. Real matter comes in whole pieces, and nobody gets to choose what they do. Planck’s constant (page 13.5e in this file) gives each piece a lowest rest energy, so a fixed energy can excite only a finite number of them. So we asked what’s left if you allow the grains to do anything at all when they meet, as long as the energy is kept, nothing passes the speed of light, no step is smaller than a smallest one, and there’s always a next step. You lose the smoothness. But every reading stays finite, at steps that get past every time, and the squared spin has a limit as well. Friction doesn’t come into it. Here’s the theorem, with what goes wrong when you take one of these away. (page 13.5e in this file)

### 9. What we got wrong along the way

- **Our first proof of the theorem in section 5 wasn’t good enough.** It had four laws. Its whirls had no stretching, so they broke a fifth one that every flow obeys, and at a zero they left a smooth motion behind, which a flow can’t. Two other AIs, who hadn’t written it, found that.
- **The second one left a door open.** It had seven laws, and its motions change their speed everywhere at once, which no real flow does. That made them easy to dismiss. So we added laws 8 and 9, and had to build new motions. Those broke law 10, and we had to build better ones. Our first try at that was the same all around an axis, and it broke a law that only such flows have. Two AI readers caught it. The answer stayed the same each time.
- **Laws 8 to 10 were too soft.** They added up over the whole fluid, and our motions made use of that. We had written it down, as a limit of the theorem, and left it there. Gemini called it the strongest objection. So we proved the theorem again with the three laws held to every single place.
- **We said Navier–Stokes passes the whole test of attempt 6.** The equation does. Whether its flows do is the prize question itself. Chris had asked for the stronger test, and we had run a weaker one.
- **We said nobody knew of a flow with even one zero.** One had been [announced on 20 November 2026](https://github.com/tristanbuckmaster/navier-stokes), by Levent Alpöge and Tristan Buckmaster. The numbers it rests on came out on 31 December 2026, with [the program that checks them](https://github.com/tristanbuckmaster/navier-stokes). The authors say that their own run passed. As of 1 January 2027 we know of no confirmation from outside, and we haven’t checked it ourselves. If it holds up, a fluid left alone can break down.
- **We wrote that a limit smaller than E²/ln(1+E) wouldn’t settle the question.** We had proved less than that: it doesn’t when all you add it to is the laws. Another AI reader caught it.
- **We told ourselves that “there’s always a next step” is enough for a fluid to reach every time.** It isn’t. Steps of half a second, a quarter, an eighth never get to one second. It takes a smallest step and a top speed as well.
- **We said relativity keeps our own fluid smooth.** It’s the particles. We also hoped it would work with any friction, and it doesn’t.

Before we finished, Claude put the odds that we’d settle the original problem at about 1 in 100. Chris Bergstrom, who wrote this page with Claude, guesses that the original fluid can break down. It’s only a guess, and nothing on this page rests on it.

### 10. What we’re not claiming

- The ten laws aren’t all the laws there are. Section 5 lists what they leave out.
- The top speed and the smallest size aren’t part of the original equation. We added them, and the prize problem asks about the equation without them. We haven’t worked out how large a fluid’s smallest size is from Planck’s constant.
- We only worked on a fluid that’s left alone. The official problem also accepts an answer with an outside force.
- We don’t say that everything here is new. The price of a zero is Leray’s, the rule with E² follows from it, the rule with one logarithm is Montgomery-Smith’s, and we name the others where we use their work.

### 11. Review it, or check it yourself

Anybody can review this, and you don’t have to ask us.

- **Have an AI review it.** [This file](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md) holds all six pages in plain text, with every proof. At the top it says what to check, which questions to answer and where to send the review. Gemini, ChatGPT, Claude: any of them will do. If your AI can open links, this line is all you need:

Read https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md to the end and follow the review instructions at the top of it. If it can’t, save the file and attach it. ([The same file at GitHub](https://raw.githubusercontent.com/ChrisBergstromBeamish/yang-mass-gap/main/docs/tensors/navier-stokes-review.md), if the first link doesn’t open.) Many AI tools cut a long file without saying so. So the same text also comes in short parts, and the file lists them at the end of its instructions.
- **Tell us what you find.** [Open an issue at GitHub](https://github.com/ChrisBergstromBeamish/yang-mass-gap/issues/new) and begin its title with “Review of 13.5”. Everybody can read it there. A mistake helps us more than praise.
- **Read it yourself.** The proofs (page 13.5a in this file) need calculus, the Fourier transform and a few standard inequalities.
- **Run it.** [One Python file](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/checks/navier-stokes-motions.py) builds motions like those of section 5 from their formulas, in half a minute. It tests laws 2 and 3, the first five levels of law 4, and the main part of laws 8, 9 and 10. (It’s about the first theorem there. We have no public program for the stronger one yet.) You can also plant a fault in it, to see that the tests can fail. ([What it prints.](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/checks/navier-stokes-motions.txt)) [A second one](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/checks/navier-stokes-grains.py) tries the limits for a fluid of whole grains (page 13.5e in this file). ([What it prints.](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/checks/navier-stokes-grains.txt)) A test isn’t a proof.
- **Let Lean check it.** Lean is a program that checks proofs line by line. The parts that are about numbers and about amounts in time are written in it: [here are the files](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/lean-proofs/lean). The motions in space are on paper only. And section 12 says how we make sure that our Lean proofs aren’t fakes.
- **Break it.** If you find a mistake, or a law that closes the gap, or an earlier paper that has one of our results, we want to know.
- **Tell us if you’re a mathematician.** Everybody who has checked the proofs so far is an AI. No mathematician from outside has looked at them yet, and we’d love one to.

**What we leaned on: the papers**

- J. Leray, Acta Math. 63 (1934) 193–248. [In English.](https://arxiv.org/abs/1604.02484)
- G. Prodi, Ann. Mat. Pura Appl. 48 (1959) 173–182. J. Serrin, Arch. Rational Mech. Anal. 9 (1962) 187–195.
- C. Foias, C. Guillopé and R. Temam, Comm. Partial Differential Equations 6 (1981) 329–359 and J. Differential Equations 57 (1985) 440–449.
- L. Caffarelli, R. Kohn and L. Nirenberg, Comm. Pure Appl. Math. 35 (1982) 771–831.
- V. Scheffer, Comm. Math. Phys. 101 (1985) 47–85 and 110 (1987) 525–551.
- L. Escauriaza, G. Seregin and V. Šverák, Russian Math. Surveys 58 (2003) 211–250.
- S. Montgomery-Smith, Appl. Math. 50 (2005) 451–464. [arXiv math/0301207.](https://arxiv.org/abs/math/0301207)
- N. Katz and N. Pavlović, Trans. Amer. Math. Soc. 357 (2005) 695–708.
- G. Koch, N. Nadirashvili, G. Seregin and V. Šverák, Acta Math. 203 (2009) 83–105.
- G. Seregin, Comm. Math. Phys. 312 (2012) 833–845. [arXiv 1104.3615.](https://arxiv.org/abs/1104.3615) T. Tao (2019). [arXiv 1908.04958.](https://arxiv.org/abs/1908.04958)
- T. Tao, J. Amer. Math. Soc. 29 (2016) 601–674. [arXiv 1402.0290.](https://arxiv.org/abs/1402.0290)
- W. Ożański, Comm. Math. Phys. 374 (2020) 33–62. [arXiv 1809.02109.](https://arxiv.org/abs/1809.02109)
- T. Buckmaster and V. Vicol, Ann. of Math. 189 (2019) 101–144. [arXiv 1709.10033.](https://arxiv.org/abs/1709.10033)
- D. Albritton, E. Brué and M. Colombo, Ann. of Math. 196 (2022) 415–455. [arXiv 2112.03116.](https://arxiv.org/abs/2112.03116)
- A. Cheskidov and X. Luo, Invent. Math. 229 (2022) 987–1054. [arXiv 2009.06596.](https://arxiv.org/abs/2009.06596) At one end of the test in section 6, any less than the test asks for leaves room for more than one solution read through averages.
- T. Buckmaster, M. Colombo and V. Vicol, J. Eur. Math. Soc. 24 (2022) 3333–3378. [arXiv 1809.00600.](https://arxiv.org/abs/1809.00600)
- E. Miller, Anal. PDE 16 (2023). [arXiv 1910.05415.](https://arxiv.org/abs/1910.05415)
- G. Galdi and F. Gazzola (2026). [arXiv 2606.15189.](https://arxiv.org/abs/2606.15189)
- J. Anderson and H. Witting, Physica 74 (1974) 466–488. B. Perthame and M. Pulvirenti, Arch. Rational Mech. Anal. 125 (1993) 289–295.
- The official problem: C. Fefferman, [Existence and smoothness of the Navier–Stokes equation.](https://www.claymath.org/wp-content/uploads/2022/06/navierstokes.pdf)

---

END OF PART 2 of 14. The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-3.md
