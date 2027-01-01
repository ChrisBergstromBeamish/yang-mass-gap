# Navier–Stokes, pages 13.5 to 13.5d, part 1 of 13

From page 13.5 (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-unsolved.html), version 4 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-2.md

---

Navier–Stokes

## Ten Laws Can’t Settle Navier–Stokes. Here’s What’s Missing.

Can a fluid, left alone, break down? It’s one of the most famous open problems in mathematics. We prove that ten laws every such fluid obeys can never rule it out, however cleverly you use them, and even if you hold the three about movement to every single place. We prove exactly what’s missing. And for a fluid made of particles we prove the answer: the population of its particles stays smooth forever.

### What’s new here, and what isn’t

**New, as far as we can find:**

- **One start, any number of breakdowns.** We put ten laws together that every fluid obeys, with the energy balance exact. From one and the same smooth start they allow no breakdown, exactly one, any other number, or infinitely many. So no proof from these laws alone can rule a breakdown out. (Section 5)
- **It stays true place by place.** Three of the laws limit how fast momentum, energy and spin can get from place to place. Hold them to every single place, and not just to the fluid as a whole. They still can’t tell you. (Section 5)
- **Exactly which times.** In 1934 Leray found a limit on when breakdowns can come. Seven of our laws are about the fluid as a whole, and for those we prove that there’s no other limit: every set of times that Leray’s allows, they allow too, from some start. (Section 5)
- **The exact line between enough and not enough.** Square the spin at every place, add it all up, and call that E. Give the laws a limit on the total of E²/ln(1+E) over time, and there’s no breakdown. Divide by that logarithm twice, and they can’t tell you any more. (Section 6)
- **A fluid of particles that stays smooth forever,** from starts far away from balance too. We chose how often its particles meet. The earlier proofs we found for fluids of this kind [stay close to balance](https://arxiv.org/abs/1811.10023), or [don’t show that the fluid is smooth](https://arxiv.org/abs/1902.07453). (Section 8)

**Not new:**

- That *one* breakdown gets past *some* of these laws. Leray (1934), Scheffer (1985), Tao (2014) and Miller (2019) each showed that for a part of them.
- Energy that’s handed from one whirl to a smaller one, faster and faster. That’s Tao’s breakdown, and Katz and Pavlović (2005) had it in a simpler model.
- That a limit on the total of E² is enough (Ladyzhenskaya, Prodi and Serrin, about 1960), that one logarithm less is still enough (Montgomery-Smith, 2005), and that a fluid with a limited speed can’t break down (Leray, 1934).
- The model behind our particle fluid (Anderson and Witting, 1974).

**And it isn’t a solution of the prize problem.** Whether the Navier–Stokes equation itself can break down is still open. We searched for earlier work, and a search can miss things. If you know of something, please tell us.

**Want to review this, or have an AI do it?** You don’t have to ask us first. [One file holds all five pages](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md), with every proof, and begins with instructions: what to check, which questions to answer, and where to send it. That’s for Gemini, ChatGPT, Claude or any other AI, and for people. Section 11 has the one line to give your AI, and says how to send us what you find. Section 12 shows how we check our own computer proofs for fakes.

### 1. What we found

Stir a fluid and leave it alone. Does its motion stay smooth forever? Or can it, all by itself, spin faster and faster until, at some moment, the numbers run off to infinity? The Navier–Stokes equation describes how fluids move. Engineers use it every day, and nobody knows the answer. There’s a [prize of one million dollars](https://www.claymath.org/millennium/navier-stokes-equation/) for it.

One start, four futures, and ten laws of fluids allow all four. We built these motions to obey the laws. They don’t solve the equation itself. The curve is E: take the spin at every place, square it, add it all up. A red dot is a breakdown, where E reaches infinity. (Drawn from the formulas of the proof, with simple numbers. The height is squeezed so that infinity fits on the page.)

**Did we solve it? Not the prize problem. Here’s exactly where it stands.**

| The question | The answer | Status |
|---|---|---|
| **Can ten laws of fluids settle it?** | **No. No proof from these ten alone will ever show that a fluid can’t break down.** Every such fluid obeys them. But from one and the same start they allow no breakdown, one, two, any number you like, or infinitely many. Watch the motion until a billionth of a second before the breakdown, and the ten laws still can’t tell you that it’s coming. It doesn’t help either to hold the laws for momentum, energy and spin to every single place. So for such a start the answer is independent of the ten laws, the way the parallel postulate is independent of Euclid’s other axioms: from them it’s undecidable. (The equation itself isn’t one of the ten. It says more.) | **Proved impossible:** section 5 |
| **What’s missing?** | **One fact.** The laws limit the total of E over time. You need a limit on the total of E². It’s been known since about 1960 that this is enough. We found how much less will still do, and for what the ten laws can tell you that line is exact. Give the fluid a top speed, and you have that limit. Give it a smallest size, and you have it too. Then there’s no breakdown. It also works the other way round: every fluid that moves and never breaks down has a top speed of its own and a smallest size of its own. | **Proved:** section 6 |
| **Is there a fluid for which we can answer it?** | **Yes, one made of particles.** It’s a textbook model, and we chose how often its particles meet. Start it off smoothly, with very few very fast particles. Then it has exactly one future, and the population of its particles stays smooth for all time. None of them reaches the speed of light. It has an equation of its own, so it isn’t Navier–Stokes. | **Solved:** section 8 |
| **Can the Navier–Stokes equation itself break down?** | **Nobody knows.** That’s the prize problem. We didn’t solve it, and we didn’t prove that it can’t be solved. We proved what isn’t enough. In November 2026 two mathematicians announced a flow that does break down. The numbers it rests on came out on 31 December, and we know of nobody from outside who has confirmed it yet (section 9). Everything above stands either way. | **Open** |

**Why it matters.** Since 1934 people have been trying to settle this with limits on energy, spin and stretching. We can now prove that these ten laws will never do it. Holding laws 8 to 10 to every single place doesn’t help. Adding the exact balances of a thousand finer levels doesn’t help either, up to any time you name. So whoever wants to prove that a fluid never breaks down has to use something that our motions don’t keep. Section 5 lists what we know of. **And that’s a test for every future proof: try it on our motions. If every step works for them too, there’s a mistake in it.** And here’s the part we like best. Before a flow of this equation can break down, it has to pass the speed of light, and then every other speed. No water does that.

“We” are Chris Bergstrom and Claude, an AI made by Anthropic. This page has the ideas, the pictures and the main formulas. Our proofs are on four more pages: How Many Zeros? The Proofs (page 13.5a in this file), A Top Speed and a Smallest Size (page 13.5d in this file), Eleven Ways In: The Math (page 13.5c in this file) and Our Own Fluid Stays Smooth: The Proof (page 13.5b in this file). If you’d rather test than read, there’s a program in section 11, and the file for reviewers.

### 2. The question

The equation says how the velocity u of a fluid changes in time. p is the pressure, and ν is the friction:

    ∂_t u + (u·∇)u + ∇p = ν∆u,   div u = 0

Start a fluid off smoothly, in all three directions of space, and leave it alone. Does it stay smooth for all time?

One number decides. Take the spin ω = curl u at every place, square it, and add it all up:

    E = ∫|ω|² dx

A fluid stays smooth for as long as E stays limited, and it breaks down when E passes every number. That sounds like the end of the road. But look at y = 1/E² instead, and the infinity turns into an ordinary 0. So we call a breakdown a **zero**.

The same moment, seen twice. On the left E passes every number. On the right y = 1/E² simply arrives at 0. Before a zero the blue curve always has to stay under the dashed line: that’s law 4, below.

How can a fluid go on after that? The energy stays finite the whole time, even while the spin runs off to infinity. Up to the first zero there’s only one flow. After it the equation still has solutions, but you have to read them through averages. Leray showed in 1934 that there always is one. For a smooth start nobody knows if there’s only one.

So the prize question is: **can there be a zero?** Chris asked a second question: **how many zeros can there be?** That one turned out to be the better way in. If the laws can’t even tell you the number, they can’t tell you that it’s none.

### 3. What it takes to say “these laws can’t settle it”

That’s easy to say and hard to show. Here’s everything you have to do first, and where we do it.

| What we have to show | How it’s met |
|---|---|
| **1. Say which laws.** “Undecidable” means nothing until you say from what. | Ten laws, written out in section 4. |
| **2. Every one is true of every flow.** | Each is proved on the page of proofs, or it’s a known theorem with its author named. |
| **3. Say how strong each law is.** A weak version of a law proves little. | The energy balance and the balance of E are exact. Laws 4, 8, 9 and 10 are limits. Where one of them needs a number, we take the smallest one that’s true of every flow. Laws 8 to 10 come in two strengths, for the whole fluid and place by place, and we have a theorem for each. The equation itself says more than these four do, and section 5 lists what. |
| **4. Build real motions in space.** Numbers that look right aren’t enough. | Every motion is given by a formula, smooth between its zeros, with div u = 0. |
| **5. Begin them all from one start.** Otherwise the start could give the answer away. | One start for all of them. Those with a zero even share their whole past up to the first one. |
| **6. Give them different numbers of zeros.** | None, any whole number, infinitely many. |
| **7. Say what the laws do rule out.** | The laws about the whole fluid put an exact limit on the times of the zeros: section 5. |
| **8. Name what’s missing,** show that it’s enough, and show that less isn’t. | Section 6, with the exact line between enough and not enough. |

### 4. Ten laws, and the price of a zero

We need three more amounts. K is twice the energy. H_n does what E does, for finer and finer detail. And S is the **stretching**: how fast a flow makes its own spin grow.

    K = ∫|u|²,   H_n = ∫|∇^nu|² (so H₀ = K and H₁ = E),   S = ∫ω·(ω·∇)u

[Picture: On the left a short, thick whirl. On the right the same whirl, four times as long and half as thick. It spins four times as fast.]

Stretch a whirl, and it gets thinner and spins faster, like a skater who brings their arms in. In this one E becomes 16 times as large. (That’s without friction.) In a flat fluid there’s no stretching, and there the problem was solved long ago.

Seven laws are about the whole fluid at once:

- **Law 1. No jumps.** Between zeros the flow is smooth. And put a small meter at a fixed place, one that averages a little: even at a zero, what it reads can’t jump.
- **Law 2. Energy is lost only to friction.** Between zeros the loss is exact, and across a zero the energy can’t go up. K′ = −2νE, so ∫E dt ≤ K(0)/2ν
- **Law 3. Only stretching can make E grow,** and that’s exact too. E′ = −2νH₂ + 2S
- **Law 4. Every level of detail has a top rate of growth.** For each n = 1, 2, 3, … there’s a fixed number c_n with

    H_n′ ≤ −νH_{n+1} + (c_n/ν³) E² H_n We call this the ladder, because each level leans on the next one up.
- **Law 5. A flow can always restart.** From any moment that isn’t a zero it stays smooth at least for the time ν³/(2c₁E²). (Leray, 1934.)
- **Law 6. Near a zero the total of the speed cubed has no limit either.** (Escauriaza, Seregin and Šverák, 2003.)
- **Law 7. Momentum and angular momentum don’t change up to the first zero, and between zeros only friction changes the helicity.** Helicity, ∫u·ω, measures how whirls are linked.

Three laws are about single places. φ and ψ are any smooth functions of place that are 0 outside a bounded region, with div φ = 0, and c₀ is a fixed number:

- **Law 8. What a small meter like that reads has a top rate of change.**

    |d/dt ∫u·φ| ≤ ν K^{1/2} H₂(φ)^{1/2} + K max|∇φ|
- **Law 9. Energy can’t move from place to place faster than the total of |u|³ allows.**

    |d/dt ∫|u|²ψ + 2ν∫|∇u|²ψ − ν∫|u|²∆ψ| ≤ c₀ ∫|u|³ · max|∇ψ|
- **Law 10. Squared spin can’t move from place to place faster than the total of |u||ω|² allows.** Take out what friction and stretching do at the place itself, and what’s left is movement:

    |d/dt ∫|ω|²ψ + 2ν∫|∇ω|²ψ − ν∫|ω|²∆ψ − 2∫ω·(ω·∇)u ψ| ≤ ∫|u||ω|² · max|∇ψ|

(H₂(φ) is H₂ with φ in place of u.) On the right sides of these three stand totals over the whole fluid. So they limit how fast anything can happen at a place. They don’t say that energy or spin has to cross the space in between.

**So there’s a stronger form of the three, place by place.** Add up only where φ or ψ changes:

    |d/dt ∫u·φ − ν∫u·∆φ| ≤ ∫|u|² |∇φ|
    |what stands on the left in law 9| ≤ ∫(|u|³ + 2|p||u|) |∇ψ|
    |what stands on the left in law 10| ≤ ∫|u||ω|² |∇ψ|

Every flow obeys these too. Now nothing gets across a place where the fluid is at rest, except by friction. There’s a theorem for the stronger form as well.

After a zero “the flow” means one of Leray’s weak solutions, with the energy inequality from almost every moment on.

#### What a zero costs

Look at a smooth stretch that ends in a zero. It has a price. Law 4 for n = 1 says that y = 1/E² can’t fall faster than 2c₁/ν³. So if a zero is coming at the time T, then before it

    E(t) ≥ √(ν³/2c₁) / √(T − t)

Add that up over a stretch of length ℓ, and the price goes with √ℓ. Law 2 says how much there is to spend. So for all the smooth stretches that end in a zero, together:

    √ℓ₁ + √ℓ₂ + √ℓ₃ + … ≤ √(c₁/2ν³) · K(0)/2ν

Leray found this in 1934. **It limits the lengths, not the number.** Stretches of ¼, ¹⁄₁₆, ¹⁄₆₄ and so on cost ½, ¼, ⅛ and so on. All together that’s 1, and there are infinitely many of them.

So these two laws seem to leave room. Do all ten leave room at once, for real motions in space, from one start? For that you need a proof.

### 5. The laws can’t tell you the number of zeros

**Theorem.** For every friction ν there’s one smooth starting motion, at rest outside a bounded region, from which the ten laws allow

- no zero at all;
- exactly n zeros, for every whole number n;
- infinitely many.

The motions that show it obey all ten laws, and **they aren’t solutions of the equation**. If one of those with a zero were, the problem would be solved. This is a theorem about what the laws can tell you, and it says: not the number of breakdowns, and not whether there’s one. **And it’s true place by place as well:** for laws 8 to 10 in the stronger form there’s a second theorem, with motions of its own.

[On the site there is a film here, with buttons.]

A motion of the same kind, with simple numbers. Each whirl is half the size of the one on its left. Red is the whirl that’s getting energy right now. Friction takes its part all the time, and no energy comes in from outside. Pick a number of zeros and press Play. The start is always the same. (The film slows down near a breakdown, or you’d miss it. Infinitely many works too. We just can’t draw them all.)

**For experts: the exact statement**

For every ν > 0 there’s a v₀ ∈ C_c^∞(ℝ³; ℝ³) with div v₀ = 0 such that for every N ∈ {0, 1, 2, …, ∞} there are a closed set Z ⊂ (0,∞) with exactly N times in it and a v ∈ C([0,∞); L²(ℝ³; ℝ³)) with div v = 0 and v(0) = v₀, and

- v is C^∞ on ([0,∞) ∖ Z) × ℝ³ with all its derivatives in L²(ℝ³), and ‖∇v(t)‖₂ and ‖v(t)‖₃ go to infinity as t goes to a time of Z;
- ‖v(t)‖₂² + 2ν∫₀^t‖∇v‖₂² = ‖v₀‖₂² for every t, across Z too;
- away from Z, law 3 holds as an equation, law 4 for all n ≥ 1 at once, and laws 8, 9 and 10 for all φ and ψ in C_c^∞. Here c_n and c₀ are the smallest numbers for which laws 4 and 9 are true of all flows. They exist, and nobody has to know their values;
- away from Z, the momentum, the angular momentum, the helicity and ∫ω·curl ω are 0, and that’s law 7. Laws 1 and 5 follow from the lines above.

All the v with N ≥ 1 are the same up to their first time in Z. None of these v solves the Navier–Stokes equation. They keep the sharper forms of law 6 as well (Seregin, 2012; Tao, 2019).

For every whole number m and every finite time there’s also a start with the same futures, up to that time, whose motions keep the exact balances of the levels H₁, …, H_m as well, together with all ten laws.

With laws 1 to 7 alone, a closed set Z ⊂ (0,∞) is possible for some start if and only if it has measure 0 and Σ√ℓ is finite, over the lengths ℓ of all the gaps in [0,∞) ∖ Z that end in a time of Z. That includes Cantor sets.

#### How the proof works

Everything is made of copies of one small whirl.

**Step 1: smaller is cheaper.** Take a whirl, and make a copy that’s half as large and moves twice as fast. Then do it again, and again:

| | | | | | … |
|---|---|---|---|---|---|
| Size | 1 | ½ | ¼ | ⅛ | goes to 0 |
| Speed | 1 | 2 | 4 | 8 | no limit |
| Energy | 1 | ½ | ¼ | ⅛ | **all together: 2** |
| Time it takes | 1 | ¼ | ¹⁄₁₆ | ¹⁄₆₄ | **all together: 1⅓** |
| Squared spin E | 1 | 2 | 4 | 8 | **no limit** |

That’s what makes three directions hard. Energy goes with speed² × size³, so each copy needs only half the energy of the one before, and a quarter of the time. Yet its squared spin doubles. All the copies together cost a finite energy and a finite time, and E has no limit. (In a flat fluid every copy would need as much energy as the first.)

Now put the copies next to each other, so that they never touch. Then every total is a plain sum over the whirls. Say copy j is μ_j times finer than the first, and p_j says how strong it is. With a speed A for the whole thing and fixed numbers u_n,

    H_n = A² u_n Σ p_j μ_j^{2n−1}

(The film makes each whirl half as large as the one before. The proof uses smaller steps, because law 4 wants that.)

**Step 2: hand the energy on.** Each copy loses its own part to friction. On top of that, a copy can hand energy to another:

    (p_j/μ_j)′ = −Rμ_j² (p_j/μ_j) + what it gets − what it gives

What one gives another gets. So when you add it all up, only the friction is left, and law 2 holds exactly, at every moment. Let copy 1 hand on to copy 2, 2 to 3, and so on. Each copy passes on a part and keeps a part, so no p_j along the row gets small. Each step is shorter than the one before, and they all fit into a finite time. At the end of it every copy has its share, and E = A²u₁ Σ p_j μ_j has passed every number. That’s a zero. Then friction stops the smallest whirls first, a larger one starts it all again, a different one each time, and the next zero comes. You can do that as often as you like.

**Step 3: an angle sets the stretching.** This was the hard one. Law 3 is exact, so we need just the right stretching at every moment, without spoiling the sizes we’ve fixed. Here’s the trick. Take a small whirl U that stretches. Turned over, U(−x) has exactly the same sizes H_n, and exactly the opposite stretching. Put both next to each other and mix them:

    cos ϑ · U(x) + sin ϑ · U(−x)

Since cos² + sin² = 1, no H_n notices ϑ. But the stretching goes with cos³ϑ − sin³ϑ, which takes every value from 1 to −1. So we turn ϑ until law 3 holds exactly, and no H_n moves. (The value we need has to lie between −1 and 1. Step 4 takes care of that.)

**Step 4: one large number does nearly all the rest.** Laws 4, 8 and 9 only say “at most”, and the faster the fluid, the more room they leave. So multiply every velocity by A, and leave the timing as it is. We can do that because these motions don’t have to solve the equation. With A large enough all three hold, and the value in step 3 gets small enough too. There’s one catch. Law 4 is infinitely many laws, one for each level, and one A has to do for all of them. It does, because the numbers c_n grow fast enough as you go up the levels. We had to prove that too. And it matters: a ladder whose numbers stay limited lets no zero through at all.

**For experts: step 4 in formulas**

    (H_n′ + νH_{n+1}) / H_n ≤ B q^{2n} (n+1)⁹ Λ²,    (c_n/ν³) E² ≥ c_n A⁴ Λ²/B

Λ says how fine the finest busy copy is, q is how much finer each copy is than the one before, and B is one fixed number. So one A is enough for all n if c_n grows faster than q^{2n} (n+1)⁹. We build flows that force c_n to grow at least like a fixed number above 1 to the power n, and then take q close enough to 1. In law 8 the two sides go with A and A², and in law 9 with A² and A³.

**Step 5: nearly all swirl.** Law 10 doesn’t give in to speed. Stretching gets faster with A just as the limit does, so a larger A buys nothing. But in a pure swirl around an axis the spin isn’t stretched anywhere. So we make each whirl nearly all swirl, with only a trace of something that stretches. Halve the trace, and the part that could break law 10 is halved too. (The trace can’t be 0, or step 3 would have nothing to work with. It may be as small as you like, because A is chosen last.)

**For experts: step 5 in formulas**

    U = a + εM,    ∫|ω·(ω·∇)U| ≤ ⅛ ∫|U||ω|²   for small ε

a = α(|x|)(e₃ × x) is the swirl. Its spin has no part around the axis, and (ω·∇)a points around the axis, so ω·(ω·∇)a = 0 at every place. M is the part that stretches. The hard part is the ending, when friction lets the whirls spread and run into each other. So all of them are lined up on one axis. Then the swirls add up to one swirl at every later time, and both parts die out at the same rate, so the trace stays a trace.

M isn’t the same all around the axis, and that’s on purpose. A flow that is keeps one more law: the distance from the axis times the speed around it never gets above its largest value. That law would rule these motions out.

Laws 1, 5, 6 and 7 follow along the way. The proofs page has every step. (page 13.5a in this file) It also has a second family of motions, for the seven laws about the whole fluid. With those the zeros can come at any times you like, as long as they add up to no time at all and Leray’s sum from section 4 is finite. (A time at which they pile up is a zero too.) Anything else the laws rule out. So we know exactly which sets of times those seven laws allow. If you don’t know how the fluid started, there’s nothing more about the times to get out of them. (Which sets all ten allow, we don’t know.)

#### Place by place: the stronger theorem

There’s a good objection to all of this. Laws 8, 9 and 10 have the whole fluid on their right sides, and our whirls use that: their energy jumps from one to the next, across fluid that’s at rest. In a real flow only friction can bring energy there. Google’s Gemini reviewed this page and called that the strongest objection. So we took the jumps away.

**Theorem, place by place.** For every friction ν there’s one smooth starting motion, at rest outside a bounded region, from which laws 1 to 7 and **the stronger forms of laws 8, 9 and 10** allow no zero, exactly n zeros for every whole number n, or infinitely many. And, friction aside, the momentum, the energy and the squared spin that cross any place are less than a flow that fast could bring. Less than a millionth of it, if you like.

These motions don’t solve the equation either. But now nothing jumps. There’s one large whirl, and it fills space. Above the middle plane it turns one way, and below it the other way. Going outwards, its speed falls with the distance: twice as far out, half as fast. Only a small core in the middle is different. Before a zero the core gets smaller and faster without end, and the rest stays nearly as it is:

[Picture: The largest speed at each distance from the middle, at four moments. The peak moves inwards and gets higher. Farther out all four curves lie on one line, the tail.]

The largest speed at each distance from the middle, at four moments before a zero. (Equal steps along both axes mean equal factors. It comes from a program that follows the whirl through time.)

**Why there’s room at every place.** Make the whole fluid A times faster. The energy that has to get through a place goes with A², and what a flow could bring there goes with A³. In the first theorem that didn’t help where the fluid was at rest, because A times 0 is 0. Now the fluid moves wherever something has to cross, except on one line and one plane. Close to those, what has to cross goes to 0 as well, and at least as fast as what’s allowed. Where the spin is 0 we need the same again for law 10. That’s the part that takes the most care.

**Who pays for the core?** Energy may be lost only to friction, so the core can’t get any from nowhere. It gets it from the same whirl, farther out, and every payment leaves a dent there. The dents have to stay small at every moment, after any number of zeros. They do: one of the two places that pay moves inwards with the core, and the other takes a step inwards after each zero. So the dents lie side by side and don’t add up.

**And law 3?** An angle does it again. Two kinds of small whirls sit inside the core, close to the middle. They stretch in opposite ways, and we mix them as in step 3.

**For experts: the exact statement**

For all ν > 0 and 0 < δ ≤ 1 there’s a v₀ ∈ C_c^∞(ℝ³; ℝ³) with div v₀ = 0 such that for every N ∈ {0, 1, 2, …, ∞} there are Z and v as in the exact statement above, where the line on laws 8, 9 and 10 now says: at every time outside Z there are a symmetric T(x) ∈ ℝ^{3×3} and F(x), Q(x), J(x) ∈ ℝ³ with

    ∂_tv − ν∆v = div T,   |T| ≤ δ|v|²

    ∂_t|v|² + 2ν|∇v|² − ν∆|v|² = div F,   |F| ≤ δ|v|³

    ∂_t|ω|² + 2ν|∇ω|² − ν∆|ω|² − 2ω·(ω·∇)v = div Q,   |Q| ≤ δ|v||ω|²

    ∂_t(v·ω) + 2νΣ∂_iv·∂_iω − ν∆(v·ω) = div J,   |J| ≤ δ|v|²|ω|

at every place. The first three give the stronger forms of section 4, with the factor δ and without the pressure, and the last one does the same for the helicity. The first two also hold across Z, in the sense of distributions. In a flow of the equation T, F and Q are −v⊗v − p, −(|v|² + 2p)v and −|ω|²v. So our motions keep the size that a flow would allow, and not the way. It’s Theorem 1d on the proofs page (page 13.5a in this file).

The first theorem isn’t out of a job. Its motions are easier to picture, and it goes with the exact balances of as many more levels as you like, and the stronger one has only law 3. Can one start do both? We don’t know.

#### What this proves

**It proves that something is impossible.** Nobody can find the number of zeros from these ten laws alone, and nobody can use them alone to prove that there are none. An argument that uses only the laws has to give the same answer for all of these motions, and they have different answers. (For a start that’s small enough the laws do give the answer: none. Ours isn’t small. Could the laws force a breakdown from some other start? We haven’t shown that they can’t.)

**It doesn’t prove that nobody can settle the prize problem.** It can’t, in this way. The equation, the energy balance and a smooth start fix the flow up to its first zero. So for each start there’s one answer, yes or no, and nobody knows it for every start.

#### Did we pick the laws that suit us?

Fair question. So we kept adding laws that could break our motions. They did, each time, and each time we built better ones.

**A limit on how fast energy can move?** The usual picture is that energy goes from large whirls to small ones, and that this takes time. Laws 8 and 9 are limits of that kind, and they don’t rule out a zero. The energy takes its time, and there’s still enough of it, because each step needs less than the one before.

**A limit on how fast spin can move?** That’s law 10. It broke the motions we had at the time. So we built better ones, with whirls that are nearly all swirl. That’s step 5. The laws still can’t tell you the number.

**Limits at every single place?** That’s the stronger form of laws 8 to 10, and it broke these motions as well, because their energy jumps. So we built the one large whirl. The laws still can’t tell you the number.

**More exact balances?** Law 3 is exact. The equation has an exact balance like it for every level H_n, and law 4 keeps only an “at most” of each. So we added the exact ones, on top of all ten laws. Add ten, or a thousand, and the laws still can’t tell you the number. (The start depends on how many you add, and on how long you watch. The whirls just behind the front share the work, and we show that their angles can always be set so that all these balances hold at once.) All of them at once? That we don’t know.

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

---

END OF PART 1 of 13. The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-2.md
