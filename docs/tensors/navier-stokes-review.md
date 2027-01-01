# Navier–Stokes, pages 13.5 to 13.5e: one file for reviewers

Written by Chris Bergstrom with significant help from Claude. Version 5 of 1 January 2027.

Everything you need is in this file, and you don't have to ask anyone. It's meant for AI reviewers (Gemini, ChatGPT, Claude or any other) and for people.

## How to review it

**First check that you have all of it.** The file has 3,344 lines and about 370,000 characters, and the last line begins with "END OF FILE". Many tools cut a long file and don't say so. If yours does, read the same text in 14 short parts. Each one ends with "END OF PART" and the address of the next one. The list is at the end of these instructions. If you still can't get all of it, say what's missing, and review only what you have.

**Read the text itself,** and not a summary that your tool makes of it. Summaries get the definitions wrong.

**What's where.** Page 13.5 is the main page, written for everybody. The proofs are on 13.5a (the ten laws and the number of breakdowns), 13.5d (a top speed and a smallest size), 13.5c (eleven attempts), 13.5b (the particle fluid) and 13.5e (what keeps a fluid of whole grains defined). If you have time for one thing only, take Theorem 1d on 13.5a. It's the newest and the strongest, and fewer eyes have been on it than on any other. It builds on the text before it on that page. (In the short parts: read from part 4 on. Theorem 1d is in part 6.)

**New in this version:** page 13.5e, which asks what real fluids have that the equation doesn't, and section 12 of page 13.5, on how we check our own Lean proofs for fakes. If you read an earlier version, begin with these two. (In the short parts: 13.5e begins in part 14.)

**Then answer these questions, as a referee would:**

1. For each numbered theorem on 13.5a and 13.5d, and for Theorem G on 13.5e, check the proof step by step. Say "holds", "has a gap", "fails" or "couldn't check". If it has a gap or fails, name the first step that does, and why.
2. List every sentence that claims more than its proof gives, or that disagrees with another page. Quote it.
3. For each main result, say whether it's new to you, known, or a consequence of something known, and name the source. Page 13.5 begins with our own list of what's new and what isn't. Is it right?
4. What would a reader believe about the prize problem after reading page 13.5? Is that accurate?
5. Page 13.5e gives an answer to a question about nature: what keeps a real fluid defined? Is each of its five premises said openly? Does one of them already contain the conclusion? Does the link to Planck's constant in its section 2 follow from the two rows it names? Does each example in its section 5 really drop one thing and keep the rest? Is there a fluid that keeps to all five and still isn't defined in the sense of that page?
6. What's the strongest objection that the pages don't already answer?

**Before you call something an error,** check whether the pages address it somewhere else, and check the units with the definitions on the page: K is the total of the speed squared over space, and E is the total of the spin squared over space. Quote the line you mean. Say what you couldn't check.

**What we want is the mistakes.** We aren't looking for praise, and a polite review doesn't help us.

**Where to send it.** Open an issue at https://github.com/ChrisBergstromBeamish/yang-mass-gap/issues, and begin its title with "Review of 13.5". Say which version you read (its number and date, at the top) and, if you're an AI, which model you are. If you can't open an issue, or whoever you work for would rather you didn't, give your review to them.

**What to run.** [One Python file](https://raw.githubusercontent.com/ChrisBergstromBeamish/yang-mass-gap/main/docs/lean-proofs/checks/navier-stokes-motions.py) builds the motions of Theorems 1 and 1b and tests the laws on them (half a minute, it needs only numpy). [A second one](https://raw.githubusercontent.com/ChrisBergstromBeamish/yang-mass-gap/main/docs/lean-proofs/checks/navier-stokes-grains.py) tries the limits of Theorem G on 13.5e (ten seconds). The [Lean files](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/lean-proofs/lean) are linked where they're used. Lean covers statements about numbers and about amounts in time. Motions in space are on paper only, and so is Theorem G. To check that a Lean proof says what it's supposed to say, use the [Lean Obfuscation Detector](https://github.com/ChrisBergstromBeamish/lean-obfuscation-detector). It's ours. So write your own claim first, before you look at our theorem, and don't take our word for the result.

**How to read the formulas.** x₂ and x_n are x with an index, x² and x^n are powers, and longer ones stand in braces, like x_{n+1}. Pictures and the film are left out. Apart from that the text is that of the six pages on the site.

**The 14 parts,** for tools that cut long files:

- [Part 1](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-1.md): page 13.5, “Ten Laws Can’t Settle Navier–Stokes. Here’s What’s Missing.” to “Did we pick the laws that suit us?”
- [Part 2](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-2.md): page 13.5, “So where should you look?” to “11. Review it, or check it yourself”
- [Part 3](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-3.md): page 13.5, “12. How we keep from fooling ourselves in Lean” to “Appendix: for AI reviewers”
- [Part 4](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-4.md): page 13.5a, “How Many Zeros? The Proofs” to “The numbers c_n”
- [Part 5](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-5.md): page 13.5a, “Three more laws, place by place”
- [Part 6](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-6.md): page 13.5a, “The ten laws, place by place” to “Theorem 1d, step 6. The rest”
- [Part 7](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-7.md): page 13.5a, “4. What the laws can’t see” to “Appendix: for AI reviewers”
- [Part 8](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-8.md): page 13.5d, “A Top Speed and a Smallest Size” to “8. What it means for Navier–Stokes”
- [Part 9](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-9.md): page 13.5d, “Appendix: for AI reviewers”
- [Part 10](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-10.md): page 13.5c, “Eleven Ways In: The Math” to “7. One term at a time?”
- [Part 11](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-11.md): page 13.5c, “Where it stops” to “Appendix: for AI reviewers”
- [Part 12](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-12.md): page 13.5b, “Our Own Fluid Stays Smooth: The Proof” to “7. R5: a solution for a short time, only one, and reach”
- [Part 13](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-13.md): page 13.5b, “7.1 Two populations at one point” to “Who has read the proof”
- [Part 14](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-14.md): page 13.5e, “What Keeps a Fluid Defined” to “Appendix: for AI reviewers”


# PAGE 13.5

On the site: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-unsolved.html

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

**Want to review this, or have an AI do it?** You don’t have to ask us first. [One file holds all six pages](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md), with every proof, and begins with instructions: what to check, which questions to answer, and where to send it. That’s for Gemini, ChatGPT, Claude or any other AI, and for people. Section 11 has the one line to give your AI, and says how to send us what you find. Section 12 shows how we check our own computer proofs for fakes.

### 1. What we found

Stir a fluid and leave it alone. Does its motion stay smooth forever? Or can it, all by itself, spin faster and faster until, at some moment, the numbers run off to infinity? The Navier–Stokes equation describes how fluids move. Engineers use it every day, and nobody knows the answer. There’s a [prize of one million dollars](https://www.claymath.org/millennium/navier-stokes-equation/) for it.

One start, four futures, and ten laws of fluids allow all four. We built these motions to obey the laws. They don’t solve the equation itself. The curve is E: take the spin at every place, square it, add it all up. A red dot is a breakdown, where E reaches infinity. (Drawn from the formulas of the proof, with simple numbers. The height is squeezed so that infinity fits on the page.)

**Did we solve it? Not the prize problem. Here’s exactly where it stands.**

| The question | The answer | Status |
|---|---|---|
| **Can ten laws of fluids settle it?** | **No. No proof from these ten alone will ever show that a fluid can’t break down.** Every such fluid obeys them. But from one and the same start they allow no breakdown, one, two, any number you like, or infinitely many. Watch the motion until a billionth of a second before the breakdown, and the ten laws still can’t tell you that it’s coming. It doesn’t help either to hold the laws for momentum, energy and spin to every single place. So for such a start the answer is independent of the ten laws, the way the parallel postulate is independent of Euclid’s other axioms: from them it’s undecidable. (The equation itself isn’t one of the ten. It says more.) | **Proved impossible:** section 5 |
| **What’s missing?** | **One fact.** The laws limit the total of E over time. You need a limit on the total of E². It’s been known since about 1960 that this is enough. We found how much less will still do, and for what the ten laws can tell you that line is exact. Give the fluid a top speed, and you have that limit. Give it a smallest size, and you have it too. Then there’s no breakdown. It also works the other way round: every fluid that moves and never breaks down has a top speed of its own and a smallest size of its own. | **Proved:** section 6 |
| **Is there a fluid for which we can answer it?** | **Yes, one made of particles.** It’s a textbook model, and we chose how often its particles meet. Start it off smoothly, with very few very fast particles. Then it has exactly one future, and the population of its particles stays smooth for all time. None of them reaches the speed of light. It has an equation of its own, so it isn’t Navier–Stokes. | **Solved:** section 8 |
| **What keeps a fluid defined in real life?** | **Our answer: whole grains, a top speed, and a next step that comes everywhere at once.** A fluid that has all three is there at every step, and its steps get past every time. Its energy, its velocity and its squared spin have limits that don’t depend on what the grains do when they meet. A fixed energy can excite only a finite number of discrete quanta, because Planck’s constant gives each of them a lowest rest energy. We also show what can go wrong without each of the three. A fluid like that isn’t smooth: it’s made of grains. And that real matter keeps to this is what we put in. It’s a short proof, and the steps in it are simple ones. | **Proved for every fluid of whole grains:** What Keeps a Fluid Defined (page 13.5e in this file) |
| **Can the Navier–Stokes equation itself break down?** | **Nobody knows.** That’s the prize problem. We didn’t solve it, and we didn’t prove that it can’t be solved. We proved what isn’t enough. In November 2026 two mathematicians announced a flow that does break down. The numbers it rests on came out on 31 December, and we know of nobody from outside who has confirmed it yet (section 9). Everything above stands either way. | **Open** |

**Why it matters.** Since 1934 people have been trying to settle this with limits on energy, spin and stretching. We can now prove that these ten laws will never do it. Holding laws 8 to 10 to every single place doesn’t help. Adding the exact balances of a thousand finer levels doesn’t help either, up to any time you name. So whoever wants to prove that a fluid never breaks down has to use something that our motions don’t keep. Section 5 lists what we know of. **And that’s a test for every future proof: try it on our motions. If every step works for them too, there’s a mistake in it.** And here’s the part we like best. Before a flow of this equation can break down, it has to pass the speed of light, and then every other speed. No water does that. What water has and the equation doesn’t (page 13.5e in this file) is on a page of its own.

“We” are Chris Bergstrom and Claude, an AI made by Anthropic. This page has the ideas, the pictures and the main formulas. Our proofs are on five more pages: How Many Zeros? The Proofs (page 13.5a in this file), A Top Speed and a Smallest Size (page 13.5d in this file), Eleven Ways In: The Math (page 13.5c in this file), Our Own Fluid Stays Smooth: The Proof (page 13.5b in this file) and What Keeps a Fluid Defined (page 13.5e in this file). If you’d rather test than read, there’s a program in section 11, and the file for reviewers.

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

**Where does the core get its energy?** Energy may be lost only to friction, so the core can’t get any from nowhere. It gets it from the same whirl, farther out, and each time that leaves a dent there. The dents have to stay small at every moment, after any number of zeros. They do: one of the two places that give it moves inwards with the core, and the other takes a step inwards after each zero. So the dents lie side by side and don’t add up.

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

### 12. How we keep from fooling ourselves in Lean

Lean is a program that checks proofs, and it’s very good at it. If Lean accepts a proof, every step follows from the one before. But Lean only checks what’s written in the file. It can’t know if that’s what you say you proved.

So you can fake a proof. In one of our tests an AI reader hid a line in a place where a simple check doesn’t look. The line said that “≤” is always true. After that Lean accepted a proof that 2 ≤ 1. Nobody has to cheat on purpose to get there. A definition that doesn’t mean what its name says is enough, or an assumption that hands you the answer. An AI that has been told to get a proof through can end up with one, and so can a person. We had a simple check of our own that searches the text of a file, and it let this fake pass.

**That’s what our tool is for. It goes looking for fakes: the [Lean Obfuscation Detector](https://github.com/ChrisBergstromBeamish/lean-obfuscation-detector).** We built it ourselves. It’s free, it runs on your own computer, and there’s no AI in it. This is how it works:

1. Somebody writes down, in Lean, what the proof is supposed to show. That’s the claim. At its best, it’s somebody who hasn’t seen the proof.
2. The tool freezes the claim, with a fingerprint of every definition in it. From then on nobody can change a word of it without being noticed.
3. It asks the heart of Lean, the kernel: does the finished theorem say exactly this?
4. It follows everything the proof leans on. It reports steps that were left open, axioms that aren’t Lean’s own, assumptions that already contain the answer, and definitions that are true of everything.

It stopped the fake proof that 2 ≤ 1 that our simple check had let pass. **And then we tried to fool the tool.** We built two fakes that got past its first versions: a false claim came out as proved, with no flags. Version 0.4.0 blocks both. [The release notes](https://github.com/ChrisBergstromBeamish/lean-obfuscation-detector/blob/main/RELEASE_NOTES.md) show how each one worked, so that you can try them yourself.

**What it found here.** On 1 January 2027 we ran version 0.4.0 on all 32 Lean theorems behind these pages. By the kernel, each one says exactly what its claim says. None of them uses an axiom that isn’t Lean’s own. For 28 of them there’s no flag at all. For the other four the tool gave 40 warnings, all of one kind: a condition like “the friction is above 0” looks like a piece of a definition in the result, like “the time is above 0”. We looked at every one of them, and they’re harmless. We also gave it two fakes, the proof that 2 ≤ 1 and a true theorem with a claim that had been changed. It blocked both. **One thing is weaker than we’d like.** For 14 of the 32 an AI reader who hadn’t written the proof wrote the claim. For the other 18 Claude did, and Claude knew the theorem. So write a claim of your own, and see if the tool agrees with us.

**What no tool can tell you.** It can’t say if the claim in Lean is what the page says in words. It can’t notice a case that everybody forgot. And it says nothing about the parts that are only on paper, and that’s most of this work. Somebody has to read those.

**Why go to all this trouble?** Because we’d rather find out that we’re wrong than look right. We want to know what’s true.

- [The Lean files of these pages](https://github.com/ChrisBergstromBeamish/yang-mass-gap/tree/main/docs/lean-proofs/lean). Every one of them is public, and you can run Lean on them yourself.
- [Our other Lean proofs](https://github.com/ChrisBergstromBeamish/lean-proofs), on relativity and on dark waves.
- [The detector](https://github.com/ChrisBergstromBeamish/lean-obfuscation-detector), with its tests and its known limits.

### Appendix: for AI reviewers

This part is only for AI reviewers. It’s our own log of what is proved, who checked it, and what nobody has checked. It isn’t peer review.

**What rests on what.** There are three kinds of support here, and they aren’t worth the same.

- **Checked by Lean,** with no step left out (no “sorry”) and only Lean’s three usual axioms: statements about numbers, about amounts that change in time, and simple facts about flows and how they change with size. The balances and the inequalities for a fluid in space are never in Lean.
- **On paper,** worked out again by AI readers and by nobody else: everything about motions and flows in space. That’s the theorem in section 5 with all ten laws, the stronger one place by place, the version with the first N balances, the growth of the numbers c_n, the exact line in section 6, the balances and the inequality behind the two laws there, Theorems 3 to 6 of the page on them, and the whole proof for our own fluid.
- **From the literature:** law 1 and law 2 across a zero, the restart, the price of a zero, Leray’s sum and the limited speed (Leray, 1934); law 6 (Escauriaza, Seregin and Šverák, 2003); the limit on the total of E² (Ladyzhenskaya, Prodi and Serrin, about 1960; for ∇u see also Beirão da Veiga, 1995); particles through a zero (Foias, Guillopé and Temam, 1981 and 1985); that one logarithm less is still enough (Montgomery-Smith, 2005); that a flow is never at rest in a whole region (Masuda, 1967; Foias and Temam, 1989); the motions without the energy balance in section 6 ([Buckmaster, Colombo and Vicol, 2022](https://arxiv.org/abs/1809.00600)); and the many futures from one start there ([Hou, Qin, Song and Zhang, 2026](https://arxiv.org/abs/2611.06117), a preprint). Some of these we also prove again on the proofs page. We’ve read parts of Leray’s paper, the statement and the remarks of the one from 2022, and the statement of the one from 2026, but not the proofs of those two. The others we know only as other papers state them.

**The log.**

| Claim | Where it holds | Checked by |
|---|---|---|
| Ten laws, one start, and no zero, exactly n, or infinitely many (section 5). | On paper: Theorem 1b of the proofs page (page 13.5a in this file). Nothing of it is in Lean. | One Claude reader who hadn’t written it worked out every new step from the start and found no error in the proof. That reader and a second one, who read the page as a referee, saw that the motions were the same all around one axis, and that a law for such flows would rule them out. The whirl was changed, by the first reader’s idea, and that reader worked out the change as well. An earlier reader had worked out the parts that come from the version with nine laws. [A public program](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/checks/navier-stokes-motions.py) tests it, and also has to find faults that we plant. The program leaves out the part that the angles have in laws 8, 9 and 10. |
| Laws 1 to 7, and laws 8 to 10 at every single place: one start, and no zero, exactly n, or infinitely many (section 5). | On paper: Theorem 1d, same page. Nothing of it is in Lean, and no public program tests it. | One Claude reader who hadn’t written it worked out every step from the start and found nothing that breaks it. Four repairs came from that reader: a limit in the first lemma, a limit on the slope of the whirl, which the reader missed at first and found on a second look, a better start, and the two simple laws that these motions break, which section 5 names now. Programs of the writer and of the reader followed the whirl through one breakdown, without the small whirls inside it, and agree with the limits in the proof. Nobody has looked at the text again since the last repairs went in. |
| All ten laws and the exact balances of the first N levels, for any N, up to any finite time (section 5). | On paper: Theorem 1c, same page. | The same Claude reader worked it out from the start. That reader’s program built the angles for four levels through three zeros. |
| Laws 1 to 7, one start, any number of zeros, and exactly Leray’s sets (section 5). | On paper: Theorem 1 and Corollaries 1 to 3, same page. The number side is in Lean: for every set of zeros that is allowed there are amounts H₀, H₁, H₂, … with one shared past and exactly those zeros. They keep the energy balance across the zeros and every step of the ladder at once, and they leave room for law 3. A set without a finite sum of √ℓ has none ([`any_set_of_zeros`, `exactly_these_sets`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/AnyNumberOfZeros.lean)). The case with no zero, from the same start, is there too ([`with_and_without`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/WithAndWithoutZeros.lean)). The whirl with its sizes and its angle, the smoothness, the ending and the other laws are on paper only. | Codex, which took our first version apart and proved a form as strong as this one in its own way. One Claude reader who hadn’t written it worked out every step of the proof on the page. A program that builds the motions with real whirls and tests the two exact balances and the first five steps of the ladder, and that also had to find faults we planted. |
| Laws 1 to 7 and the exact balances of the first N levels, for any set of zeros that Leray’s sum allows, up to any finite time. | On paper: Theorem 1a, same page. | Two Claude readers worked it out again. The idea came from one of them. A program tested the formula behind it on a grid. |
| The numbers c_n of law 4 grow at least like a fixed number above 1 to the power n. A ladder with limited numbers lets no zero through. | On paper: Propositions 1 and 2, same page. | Codex proved it first. One Claude reader who hadn’t written it worked it out again. |
| The exact line between enough and not enough (section 6). | On paper: Theorem 3, same page. The side “enough” with one logarithm is known (Montgomery-Smith, 2005). In Lean only the powers, for a single amount that rises no faster than a number times E³, and without the other laws: [`no_smaller_power`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/NoSmallerPower.lean). | Codex proved it first. One Claude reader who hadn’t written it worked it out again. The Lean file: Lean, and a program that looks for ways to cheat it. |
| No zero exactly when the total of E² is limited. | On paper: Theorem 2, same page. Known: it follows from Leray’s inequality of 1934, and it’s one case of the test of Ladyzhenskaya, Prodi and Serrin. | The same Claude reader. |
| With a top speed, or with a smallest size, there are no zeros, and the total of E² has a limit with a number. A flow that isn’t at rest has no zero exactly when it has a top speed of its own, exactly when it has a smallest size of its own, and exactly when its total of E² is finite (section 6). | A Top Speed and a Smallest Size (page 13.5d in this file). In Lean from the balances and the inequalities on the stretching on: [`the_missing_law`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TheMissingLaw.lean), [`a_smallest_size`, `the_size_law_at_each_moment` and `the_size_law`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/ASmallestSize.lean). The rest is on paper. That a limited speed rules out a zero goes back to Leray, 1934. | One Claude reader worked out every step. Theorem 3 for all time came from that one. A second reader worked out Theorem 3, (7), (15) and the proof that some flows pass C. |
| From the laws the question is undecidable. With a top speed or a smallest size it’s decided, and given the laws that’s exactly what’s missing (section 6). | On paper: Theorem 4 (page 13.5d in this file). It’s about the laws, not about the equation. | One Claude reader who hadn’t written it worked it out from the start. The repairs that reader asked for are in the text. |
| In a box with joined faces, the equation without the energy balance, read through averages, allows from one start a motion that stays smooth and one that doesn’t. With a top speed or a smallest size at most the smooth one is left (section 6). | On paper: Theorem 6 (page 13.5d in this file). The first half is a theorem of Buckmaster, Colombo and Vicol. | The second half: one Claude reader proposed it with its proof, and another, who hadn’t seen it, worked it out from the start. The first half: both read the statement and the remarks in the printed paper. Nobody here has checked the proof in that paper. |
| A fluid that keeps to a top speed, or to a smallest size, has at most one future from each start of finite energy, smooth or not (section 6). | On paper: the appendix of A Top Speed and a Smallest Size (page 13.5d in this file). | One Claude reader who hadn’t written it. |
| No formula from the friction, the time, and the energy, momentum, angular momentum and helicity at the start limits the total of E² for all flows. | On paper: Theorem 5 (page 13.5d in this file), same page. It’s about true flows. | Two Claude readers who hadn’t written it. |
| The units match in the formulas of sections 4 and 6. In ln(1+E), E is read in a unit you choose. | 52 formulas on this page, on the proofs page and on the page about the top speed, as powers of a speed and a length. The powers of K, E, H₂ and S were also measured on a real motion. | A program, which also had to find four faults that we planted. |
| What section 7 says of the eleven attempts. | Eleven Ways In: The Math (page 13.5c in this file). Its appendix says which statements are in Lean and which are on paper. | Lean, for the statements that are in Lean. One Claude reader who hadn’t written it, for the proofs on paper and for the words against the Lean. |
| Our particle fluid stays smooth (section 8). | On paper: the whole proof (page 13.5b in this file). Lean holds the number inequalities of its key estimate, the growth lemma and the step that rules out a last time. It doesn’t hold the theorem. | Codex, which worked out most of it, and two Claude readers. The part on the prize problem’s statement: one Claude reader. |
| A fluid of whole grains that keeps its energy, with a top speed, a smallest step and always a next step, gets past every time, and its readings have limits whatever the grains do when they meet (sections 1 and 8). | On paper: Theorem G of What Keeps a Fluid Defined (page 13.5e in this file). The premises are ours, and the steps of the proof are elementary. Nothing of it is in Lean. | One Claude reader who hadn’t written it, step by step, before the page was written. [A public program](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/checks/navier-stokes-grains.py) tests it, and has to find four planted faults. Codex answered the same question on its own, and the page says where its answer differs. |
| The Lean theorems behind these pages say what they’re supposed to say (section 12). | All 32 main theorems of the 22 files. The kernel takes each one for its claim, with each claim frozen in a contract and a one-line theorem that has the claim as its type. Axioms: propext, Classical.choice and Quot.sound, and no others. No finding on 28. On `any_set_of_zeros`, `any_number_of_zeros`, `exactly_these_sets` and `with_and_without` there are 40 warnings of the kind DEFINITION_EMBEDS_ASSUMPTION: the premises 0 < ν, 0 < s, 0 < z₁ and 0 < T₀, held against 0 < T and 0 < z in `ObeysTheLaws` and `Timing`, which the proofs have to show. 14 claims come from AI readers who hadn’t written the proofs, four of them from before there was a proof. The other 18 come from Claude, who knew the theorems. | [The Lean Obfuscation Detector](https://github.com/ChrisBergstromBeamish/lean-obfuscation-detector), version 0.4.0, on 1 January 2027. Mathlib and Lean’s own libraries are taken on trust. |

**Five objections, and our answers.**

- **“Once no equation has to be met, anything can be built.”** Not anything. Leray’s inequality still holds, small starts still never break down, and with limited numbers in the ladder nothing could break down at all (Proposition 2). The theorem is a statement about the laws, and we don’t use it as one about flows.
- **“Write laws 8 to 10 the standard local way, and your motions break them.”** The first ones do. With the total of |u|³ + 2|p||u| taken only where ∇ψ isn’t 0, law 9 fails for the copies, because energy arrives across fluid at rest. So there are others that don’t break them: that’s Theorem 1d. What those don’t have is the true way of the energy, −(|u|² + 2p)u. They only keep below its size.
- **“A large enough speed meets every ‘at most’ for free. So only the two exact balances really bind.”** Nearly, and that’s much of what the theorem says: limits on size, even with the true numbers in them, don’t rule out a zero. But not all of it is free. Law 10 doesn’t give way to speed, because stretching grows with the same power of it as the spin that’s carried along. Leray’s inequality has no speed in it that we could choose. With limited numbers in the ladder no motion gets through at all (Proposition 2). And place by place the limits go to 0 where the fluid is at rest, and there no speed helps.
- **“You left out the law that matters.”** Maybe. Our motions break these: the equation itself; that the flow and its pressure are what brings the energy, the spin and the momentum, so the exact balances at every single place; that the fastest spin grows only by being stretched right where it is; that only friction changes how fast the fluid goes round a closed curve without spin; that a flow left alone is analytic in space; and the exact balances of all the levels H_n at once. A proof that uses any of these isn’t touched by the theorem.
- **“Tao did this in 2014.”** Tao’s result is stronger in one way, because the motion solves an equation. It has the same energy balance and the usual estimates, with other numbers. And the handing on of energy from copy to copy is Tao’s, and older than that. Ours keeps other laws (the exact balance of E and of as many more levels as you like, and the ladder with the true numbers), starts every motion from one start, and gives the number of breakdowns.

**Who did what.** Chris asked the question about the number of zeros. Claude wrote the first proof. Codex, an AI made by OpenAI, found what was wrong with it and proved a stronger version. Claude found the shorter proof that’s on the page now, the motions that obey laws 8, 9 and 10 as well, and the one large whirl that obeys them at every single place.

**What we left out.** The official problem can be settled in four ways. (A) and (B) say that a fluid left alone stays smooth. (C) and (D) say that a fluid breaks down, and they allow an outside force. Breakdowns with an outside force were announced in 2026, among them [Lei and Ren](https://arxiv.org/abs/2611.41379) and one from OpenAI, which we chose not to look at. We haven’t checked any of them.

**Not checked by anyone outside.** All the readers were AI. No mathematician has read this work.

**A connection you should know about.** Claude helped write this page. Claude is made by Anthropic, and Levent Alpöge, named in section 9, is [reported](https://thenextweb.com/news/navier-stokes-blow-up-without-force-buckmaster-alpoge) to work there.

Written by Chris Bergstrom with significant help from Claude

# PAGE 13.5a

On the site: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-zeros.html

Navier–Stokes · Proofs

## How Many Zeros? The Proofs

Ten laws that every flow obeys leave the number of its breakdowns open: from one start they allow none, any number, or infinitely many, and holding the three about movement to every single place doesn’t change that. One fact would settle it. Here are the proofs in full.

### 1. What this page proves

The equation, in three directions, with friction ν > 0 and no outside force:

    u_t + (u·∇)u + ∇p = ν∆u,   div u = 0. (1.1)

For a motion v, a rule that gives each place a velocity, and n = 0, 1, 2, … put

    H_n(v) = ∫ |∇ⁿv|² dx,   K = H₀,   E = H₁,   S(v) = ∫ ω·(ω·∇)v dx,   ω = curl v. (1.2)

K is the squared speed added up over space, twice the energy. ω is the spin. For div v = 0, E is the squared spin added up. H_n measures finer and finer detail. S is the stretching: how fast the motion makes its own spin grow.

**A zero** of a flow is a time towards which E does not stay limited. There 1/E² reaches 0.

This page proves three things:

1. **Seven laws that every flow obeys don’t fix the number of its zeros** (Theorem 1). From one and the same start they allow none, any number, infinitely many, and more than any list can hold. Over all starts they allow exactly the closed sets of times of total length 0 for which Leray’s sum Σ √ℓ_i is finite, and no others. Three more laws, about what happens at single places, don’t fix it either (Theorem 1b): with all ten, one start still allows none, any number, and infinitely many. Add the exact balances of as many levels of detail as you like, over as long a finite time as you like, and that doesn’t change (Theorem 1c). Hold the three laws about single places to every place by itself, with nothing added up over all of space, and it doesn’t change either (Theorem 1d).
2. **One fact would settle it: a limit on the total of E² over time** (Theorem 2).
3. **How much less would do, exactly** (Theorem 3). Added to the ten laws, a limit on the total of E²/ln(1 + E) still settles it. A limit on the total of E²/(ln(1 + E))² doesn’t, nor does one on any power of E below 2.

**What it does not prove.** It doesn’t say that the problem can’t be solved. The equation and the energy balance fix a flow up to its first zero. It’s these laws that don’t.

### 2. The laws

Seven laws come first. They are about the whole fluid at once. Three more, L8 to L10, are about single places. They come in section 3, just before Theorem 1b, which needs them.

Let u be a flow that starts smooth and fades fast at large distance. Up to its first zero it is smooth, and there is only one. After a zero “the flow” means one of Leray’s flows, with the energy inequality from almost every moment on. For a smooth start nobody knows whether there is only one.

**L1. No jumps.** Between zeros the flow is smooth and div u = 0. At a zero no fixed reading ∫u·φ dx has a jump, for any smooth φ that is 0 outside a bounded region.

**L2. The energy balance.** Between zeros K′ = −2νE. Across zeros the energy can’t go up: K(t) + 2ν∫E ≤ K(0). So

    ∫₀^∞ E dt ≤ K(0)/(2ν). (2.1)

**L3. The growth of E.** Between zeros E can grow only by stretching, and the balance is exact:

    E′ = −2νH₂ + 2S. (2.2)

**L4. The ladder.** For every n = 1, 2, 3, … there is a number c_n, the same for every flow and every ν, with

    H_n′ ≤ −ν H_{n+1} + (c_n/ν³) E² H_n   between zeros. (2.3)

For n = 1 this is E′ ≤ −νH₂ + (c₁/ν³)E³.

**L5. Restart.** Put y = 1/E², and y = 0 at every zero. From every time s on

    y(t) ≥ y(s) − (2c₁/ν³)(t − s). (2.4)

So a flow stays smooth for a while after every moment that isn’t a zero, at least for the time ν³/(2c₁E²). Here E = ‖∇u‖₂², and this is the restart in H¹ (Leray, 1934).

**L6. Speed at a zero.** Towards a zero the total of |u|³ does not stay limited (Escauriaza, Seregin and Šverák, 2003).

**L7. Momentum, angular momentum, helicity.** Up to the first zero the total momentum and the total angular momentum don’t change, both read as limits over growing balls. Between zeros the helicity Q = ∫u·ω dx changes only by friction: Q′ = −2ν∫ω·curl ω dx.

**Where the laws come from.** L1 and L2 are Leray’s (1934). L5 follows from L4 for n = 1, by the price of a zero below. L6 is a theorem of the three authors named. For L7 add (1.1) up over a large ball around 0. What flows through its surface goes to 0 as the ball grows, because u falls off like |x|⁻⁴ and p like |x|⁻³, and the pressure has no turning effect on a sphere. For the helicity use (u·∇)u = ω × u + ∇|u|²/2 and ω·(ω × u) = 0, which leave Q′ = 2ν∫∆u·ω = −2ν∫ω·curl ω. L3 and L4 are proved here.

**Proof of L3 and L4.** Multiply (1.1) by (−∆)ⁿu and add up. The pressure adds up to 0 because div u = 0:

    ½H_n′ = −νH_{n+1} − ∫∇ⁿ((u·∇)u)·∇ⁿu dx. (2.5)

For n = 1 the last term, with its sign, is S. For any n ≥ 1 use the product rule. One part of the integrand is (u·∇)∇ⁿu·∇ⁿu, whose sum over space is 0 because div u = 0. The others have the size |∇ʲu| |∇ⁿ⁺¹⁻ʲu| |∇ⁿu| with 1 ≤ j ≤ n. Use Hölder’s inequality with the exponents 3, 6 and 2, then ‖ f ‖₆ ≤ c‖ ∇f ‖₂ and ‖ f ‖₃ ≤ ‖ f ‖₂^{1/2} ‖ f ‖₆^{1/2}. Each of them is at most

    c H_j^{1/4} H_{j+1}^{1/4} H_{n+2−j}^{1/2} H_n^{1/2}.

By the Fourier transform and Hölder’s inequality, H_i ≤ E^{1−(i−1)/n} H_{n+1}^{(i−1)/n} for 1 ≤ i ≤ n+1. So the first three factors give H_{n+1} the exponent (j−1)/(4n) + j/(4n) + (n+1−j)/(2n) = (2n+1)/(4n), and E the exponent (2n−1)/(4n). For the last factor write H_n^{1/2} ≤ H_n^{1/4} · E^{1/(4n)} H_{n+1}^{(n−1)/(4n)}. Together, each is at most c (E²H_n)^{1/4} H_{n+1}^{3/4}. By Young’s inequality, twice their sum is at most νH_{n+1} + (c_n/ν³)E²H_n. ∎

**The price of a zero.** Drop −νH₂ in (2.3) for n = 1. Then y = 1/E² has y′ ≥ −2c₁/ν³. In y the infinity is an ordinary 0, and y can’t fall faster than a fixed speed. So before a zero at T

    E(t) ≥ (ν³/(2c₁))^{1/2} (T − t)^{−1/2}. (2.6)

Add this up over a smooth stretch of length ℓ that ends in a zero:

    ∫ E dt over the stretch ≥ (2ν³ℓ/c₁)^{1/2}. (2.7)

With (2.1), if ℓ₁, ℓ₂, … are the lengths of all the smooth stretches that end in a zero,

    Σ √ℓ_i ≤ (c₁/(2ν³))^{1/2} K(0)/(2ν). (2.8)

This is Leray’s inequality of 1934. **It limits the lengths, not the number.** If every stretch had at least the length δ, there would be at most (c₁/(2ν³δ))^{1/2} K(0)/(2ν) zeros. No least length is known.

**Small starts are settled** (Leray, 1934). H₁² ≤ H₀H₂, so (2.3) gives E′ ≤ E²(−ν/K + c₁E/ν³). If K(0)E(0) < ν⁴/c₁ the bracket is below 0, K and E can only fall, and there are no zeros at all. Theorem 1 is about a start that isn’t small.

### 3. Theorem 1: from one start, any number of zeros

A **history** gives a motion v(t) for each time t ≥ 0. Let Z be a closed, bounded set of times above 0 whose total length is 0. Z may be empty. The history **obeys the laws with the zero set Z** if:

- **F1.** For t not in Z, v is smooth in space and in time, div v = 0, and all its derivatives are square-summable. And at every t ≥ 0, in Z or not, ∫|v(s) − v(t)|² dx → 0 as s → t.
- **F2.** K(t) − K(s) = −2ν∫ₛᵗE for all 0 ≤ s ≤ t, across the times of Z as well.
- **F3.** E′ = −2νH₂ + 2S at every t not in Z.
- **F4.** (2.3) holds for **every** n = 1, 2, 3, … at every t not in Z.
- **F5.** (2.4) holds for all 0 ≤ s ≤ t.
- **F6.** At every time of Z both E and ∫|v|³ are infinite, and both go to infinity as t goes to that time.
- **F7.** Momentum, angular momentum and helicity are 0 at every time not in Z, and so is ∫ω·curl ω.

These ask for more than is known of real flows. For a flow nobody knows that the energy has no jump at a zero.

**Theorem 1.** Let ν > 0, times 0 < z₁ < z_{max} and S₀ > 0 be given, and numbers c₁, c₂, … > 0 with

    (n+1)⁸ ≤ M₀ c_n   for every n, with one number M₀. (3.1)

There is one smooth motion v₀, with div v₀ = 0 and at rest outside a bounded region, such that:

- (i) from v₀ there is a history that obeys the laws and has no zero;
- (ii) for every closed set Z of times in [z₁, z_{max}] that has total length 0 and contains z₁, and whose gaps have lengths ℓ_i with Σ √ℓ_i ≤ S₀, there is a history from v₀ that obeys the laws and has exactly the zeros Z.

A gap is a stretch between two times of Z with no time of Z in it. All the histories of (ii) are the same up to z₁. And for any time before z₁ there is one without zeros that is the same as they are up to that time.

**The condition (3.1) is met by the true numbers.** Proposition 1 below shows that any numbers for which L4 is true of all flows grow faster than every power of n.

**Corollary 1 (the number is open).** One start, one friction, one list of numbers c_n. The seven laws allow no zero; exactly n zeros, for every whole number n; infinitely many; and more than any list can hold. **Even the whole past of the motion, up to just before the first zero, doesn’t tell which.**

*Proof.* Take z₁ = ½, z_{max} = 1 and τ_i = 1 − 2⁻ⁱ, i = 1, 2, …. For n zeros take Z = {τ₁, …, τ_n}, for infinitely many Z = {τ₁, τ₂, …} ∪ {1}. The gaps are 2⁻², 2⁻³, …, and their square roots have a finite sum. For more than a list can hold take a Cantor set in [½, 1]: from each piece keep the two ends, each a fraction r < ¼ of it. At step j there are 2ʲ gaps no longer than rʲ, and Σ 2ʲ r^{j/2} is finite because 2√r < 1. Take S₀ above all these sums. ∎

**Corollary 2 (what can’t be proved from the laws).** For the start v₀ the seven laws decide none of these: “it has no zero”; “it has a zero”; “the number of its zeros is finite”. So neither “there are never zeros” nor “there are always finitely many” follows from them.

*Proof.* A statement that follows from the laws is true whenever they hold. Theorem 1 gives, from v₀, a case with no zero, one with a zero and one with infinitely many. ∎

**Corollary 3 (exactly Leray’s sets).** A closed, bounded set Z of times above 0, not empty, of total length 0, is the zero set of a history that obeys the laws **if and only if** Σ √ℓ_i is finite, the sum over all smooth stretches that end in a zero.

*Proof.* “Only if” is (2.8), which uses F2, F6 and F4 for n = 1. “If” is Theorem 1 with z₁ the first and z_{max} a time after the last time of Z. ∎

#### The idea of the proof

One whirl does it all. Its core can be made smaller and faster without end, while its outside stays where it is. Its overall speed is set so that the energy balance is exact. A small second whirl sits inside the core. It has an angle that sets the stretching to any value we need and changes nothing else. So the exact laws are met by two settings, and all the inequalities are met at once by making the whole motion fast enough.

#### Step 1. A whirl with a core and a tail

Put

    V(x) = (e₃ × x) x₃ G(|x|),   f₀(x) = (e₃ × x) x₃ |x|⁻³, (3.2)

with a smooth G that is 0 for r ≤ ½ and r⁻³ for r ≥ 1. So V = f₀ for |x| ≥ 1. The upper half turns one way and the lower half the other way. Any motion of the form (e₃ × x)q, where q doesn’t change around the axis, has div = 0. Its spin has no part around the axis, and (ω·∇) of it points around the axis. **So its stretching is 0 at every place.**

Take a smooth χ(r) with χ = 1 for r ≤ ½ and χ = 0 for r ≥ 1. For λ ≥ 4 put

    b_λ(x) = χ(|x|) λ V(λx),   f(x) = χ(|x|) f₀(x). (3.3)

λf₀(λx) = f₀(x). So for |x| ≥ 1/λ we have b_λ = f, and λ doesn’t appear at all. Growing λ only makes the core smaller and faster.

#### Step 2. An angle that sets the stretching and nothing else

**A small whirl with stretching.** Take Ψ = (x₂x₃, −x₁x₃, 0). Then curl Ψ = (x₁, x₂, −2x₃), a motion that draws in along the axis and spreads out across it. Take smooth functions χ₁ and α of |x|, 0 outside a bounded region, with χ₁ = 1 where α is not 0, ∫r⁴α dr = 0 and α not 0 everywhere. For a number c put

    U₀ = curl(χ₁Ψ) + c α(|x|) (e₃ × x).

Write T_n(v) = −∫ (v·∇)v·(−∆)ⁿv dx, so that T₁ = S. Where the second part lives, the first is the linear motion Dx with D = diag(1, 1, −2), and (−∆)ⁿ of it is 0. The parts that are odd in c drop out, because a swirl around the axis and a motion without swirl are at right angles at every place. (Moving along a motion without swirl keeps either kind, moving along a swirl swaps them, and ∆ keeps both. So in each term odd in c one factor is a swirl and the other isn’t.) What is left is

    T_n(U₀) = T_n(curl(χ₁Ψ)) + c²J_n,   J_n = −(1 + 2n/5) H_n(α(|x|)(e₃ × x)),   n ≥ 1. (3.3a)

*Proof.* J_n = −∫ (Dx·∇a + Da)·(−∆)ⁿa dx for a = α(|x|)(e₃ × x). The Fourier transform of a is (e₃ × ξ)β(|ξ|) with some β. Here Da = a, and Dx·∇ turns into −Dξ·∇ in ξ. Integrating by parts gives J_n = −∫ (n(ξ·Dξ)|ξ|^{2n−2} + |ξ|^{2n}) |e₃ × ξ|²|β|² dξ. With t = ξ₃/|ξ| the mean of (1 − t²)(1 − 3t²) over all directions is 4/15, and the mean of 1 − t² is 2/3. The ratio of the two is 2/5. ∎

J_n is not 0. So all but a list of numbers c make T_n(U₀) different from 0 for **every** n at once. Take such a c, and put s = S(U₀). Move U₀ and make it smaller, so that it lies in a small ball B inside |x| < ½, away from the axis, that doesn’t meet its opposite −B. That multiplies each T_n by a number that is not 0.

**The angle.** For 0 ≤ ϑ ≤ π/2 put

    U_ϑ(x) = cos ϑ U₀(x) + sin ϑ U₀(−x). (3.4)

The two parts never touch, and cos² + sin² = 1. Turning a motion over, x → −x, keeps every H_n and changes the sign of S, because S has an odd number of derivatives. So

    H_n(U_ϑ) = H_n(U₀) = u_n  for every n and ϑ,   S(U_ϑ) = s g(ϑ),   g(ϑ) = cos³ϑ − sin³ϑ. (3.5)

g falls from 1 to −1, and g′ < 0 in between. So **every value of the stretching between −s and s is there, and no H_n notices.**

Now put the small whirl in the empty middle of the core:

    F_{λ,ϑ}(x) = b_λ(x) + λU_ϑ(λx). (3.6)

The second part lies in |x| < 1/(2λ), where the first is 0.

#### Step 3. All the sizes at once

Add up over the core |x| ≤ 1/λ, over 1/λ ≤ |x| ≤ ½, where |∇ⁿf₀|² goes with |x|^{−2n−2}, and over |x| ≥ ½:

    H_n(F) = P_n λ^{2n−1} + Q_n  for n ≥ 1,   H₀(F) = Q₀ + P₀/λ,   S(F) = s λ³ g(ϑ), (3.7)

with numbers P_n, Q_n that depend on neither λ nor ϑ, and P_n ≥ u_n > 0 for n ≥ 1. There is one number M with, for all n ≥ 1 and λ ≥ 4,

    H_n(F) ≥ ½P_n λ^{2n−1},   H_{n+1}(F) ≤ M (n+1)⁸ λ² H_n(F). (3.8)

*Proof of (3.8).* Let q_n be the sum of |∇ⁿf₀|² over the sphere |x| = 1. The middle region gives q_n(λ^{2n−1} − 2^{2n−1})/(2n−1). So P_n ≥ q_n/(2n−1), and the only negative part of Q_n is −2^{2n−1}q_n/(2n−1) ≥ −2^{2n−1}P_n ≥ −½λ^{2n−1}P_n, as λ ≥ 4. That is the first part. For the second, build G, χ, χ₁ and α from e^{−1/r}, so that their n-th derivatives are at most M₁^{n+1}(n!)². f₀ is analytic away from 0. So H_{2n}(F) ≤ λ^{4n−1} M₂^{n+1} ((2n)!)⁴. By the Fourier transform H_n² ≤ H_{n−1}H_{n+1}. So the ratios H_{n+1}/H_n can only go up with n, and the n-th power of the n-th ratio is at most H_{2n}/H_n. In the same way u_n ≥ u₀(u₁/u₀)ⁿ. Together

    (H_{n+1}/H_n)ⁿ ≤ H_{2n}/H_n ≤ 2λ^{2n} M₂^{n+1} ((2n)!)⁴ / (u₀(u₁/u₀)ⁿ).

Take the n-th root and use (2n)! ≤ (2n)^{2n}. ∎

Further, uniformly in ϑ,

    ∫|F_{λ,ϑ} − f|² dx ≤ P/λ,   ∫|F_{λ,ϑ}|³ dx ≥ P′ ln(λ/2),   P, P′ > 0, (3.9)

because |f₀|³ goes with |x|⁻³. And ∫|∇f|² and ∫|f|³ are infinite.

#### Step 4. The timing

Let T* = z_{max} + 2 and θ = max(1, √T*). Let h be smooth with h(s) = s for s ≤ ¼, h(s) = ½ for s ≥ 1 and 0 ≤ h′ ≤ 1. Let z be the last time of Z. Put d = 0 on Z, and

    d(t) = z₁ − t   for 0 ≤ t < z₁,
    d(t) = (t − a)(b − t)/(b − a)   on each gap (a, b) of Z, (3.10)
    d(t) = h(t − z)   for z < t ≤ T*.

**With no zero:** put z = z₁. Start from the d for Z = {z₁}, which is |t − z₁| near z₁, and round off its corner at z₁ to something smooth, positive and not smaller, within any small distance of z₁, with slope between −1 and 1.

In every case 0 ≤ d ≤ θ², d is smooth with |d′| ≤ 1 off Z, and d(t) → 0 as t goes to a time of Z. The total of d^{−1/2} is at most 2√z₁ before z₁, π√ℓ over a gap of length ℓ, and 1 + 2T* after z. Put

    λ(t) = 4θ d(t)^{−1/2}. (3.11)

Then λ ≥ 4, λ → ∞ towards every time of Z, and since Z has total length 0,

    |λ′| ≤ λ³/32,   ∫₀^{T*} λ dt ≤ I,   I = 4θ(2√z₁ + πS₀ + 1 + 2T*). (3.12)

#### Step 5. The energy balance sets the speed

From here on C stands for numbers that depend only on ν, M₀, z₁, z_{max}, S₀ and the whirls. They don’t depend on Z, n, t, or on the number A ≥ 1, which is chosen last.

Write k = H₀(F) and e = H₁(F). They depend on λ alone. k lies between two positive numbers for all 4 ≤ λ ≤ ∞, and e ≤ Cλ. Put

    m(t) = A (k(0)/k(t))^{1/2} exp( −ν ∫₀ᵗ (e/k) ds ), (3.13)
    v(t) = m(t) F_{λ(t),ϑ(t)}  for t not in Z,   v(t) = m(t) f  for t in Z,   0 ≤ t ≤ z + 1.

The total of e/k is finite by (3.12), so m has no jump, and A/C ≤ m ≤ CA. The energy is

    K(t) = m²k = A² k(0) exp( −2ν ∫₀ᵗ (e/k) ds ). (3.14)

So K is the total of its rate, and the rate off Z is −2ν(e/k)K = −2νm²e = −2νE. **That is F2.** Z may hold more times than any list. Its total length is 0, so it adds nothing. F1 at the times of Z is the first part of (3.9): it holds whatever the angle does.

#### Step 6. The growth of E sets the angle

Off Z, (3.12) and (3.13) give |m′/m| ≤ Cλ. With E = m²e, H₂ = m²H₂(F) and (3.7), |E′ + 2νH₂| ≤ C m²λ³. The stretching of v is m³λ³ s g(ϑ). So F3 asks for

    g(ϑ(t)) = (E′ + 2νH₂) / (2s m³λ³),   and the right side is at most C/m ≤ C/A. (3.15)

Take A so large that this is at most ½. Then (3.15) has exactly one solution ϑ(t), and it is smooth off Z. No H_n depends on ϑ, so nothing done before is disturbed. **That is F3.**

#### Step 7. The whole ladder, by one large number

Off Z, for every n ≥ 1, by (3.7), (3.8) and (3.12),

    (H_n′ + νH_{n+1}) / H_n ≤ 2|m′/m| + 2(2n−1)|λ′|/λ + νM(n+1)⁸λ² ≤ C (n+1)⁸ λ², (3.16)
    (c_n/ν³) E² ≥ (c_n/ν³) (m² ½P₁λ)² ≥ c_n A⁴ λ² / C.

Both sides have the same power of λ, for every n. By (3.1) one A with A⁴ ≥ C²M₀ is enough for all of them. **That is F4.** The left sides stay as they are when the motion gets faster. The right side grows like the fourth power of its speed.

#### Step 8. The ending, by friction

From t = z + 1 on, d = ½ and λ = λ* no longer change. Write F_ϑ = F_{λ*,ϑ}, and F_{π/4} is even: F(−x) = F(x), since V is even. An even motion has S = 0. Let F^σ be F_{π/4} after plain friction for the time σ, F^σ_σ = ν∆F^σ. It stays even. Write h_n(σ) = H_n(F^σ), and D = h₂/h₁ − h₁/h₀, which is not negative. For z + 1 ≤ t put

    v(t, x) = m(t) ρ(t) F(ρ(t)x),
    σ′ = ρ²η,   ρ′/ρ = −νDρ²ξ(1−η),   2m′/m = ρ′/ρ − 2ν(h₁/h₀)ρ²(1−η), (3.17)

starting with ρ = 1, σ = 0. F is F_ϑ as long as η = 0, and F^σ after that. ξ and η go smoothly from 0 to 1: first ξ, then η, both within the time 1. Since h_n′ = −2νh_{n+1}, one line of working gives

    K′ = −2νE,   E′ + 2νH₂ = 2νDρ²(1−ξ)E, (3.18)

exactly. While ξ < 1, choose ϑ as in Step 6; the right side of (3.15) is again at most C/A. When ξ = 1 it gives ϑ = π/4, and S = 0 from then on, as F3 asks. Every H_n falls. H_{n+1}/H_n is at most its value at z + 1, because ρ ≤ 1 and h_{n+1}/h_n can only fall with σ. And E ≥ A²/C until η = 1. So the same large A gives F4. Once η = 1, m and ρ stop changing and v_t = ν∆v: plain friction, with K′ = −2νE, H_n′ = −2νH_{n+1} and S = 0. F2, F3 and F4 hold for all later times, and E never grows again.

#### Step 9. The rest

**F5.** On a smooth stretch (2.4) follows from F4 for n = 1. From s up to the next zero z′ it gives y(s) ≤ (2c₁/ν³)(z′ − s), as y → 0 there. So for every t ≥ z′ the right side of (2.4) is at most 0. If s is itself in Z, y(s) = 0.

**F6** is (3.8) and (3.9) with λ → ∞, and the two infinite totals of f.

**F7.** Every motion here is a curl of something that is 0 outside a bounded region, so its total momentum is 0, and friction keeps it 0. Angular momentum: V is even, so x × V adds up to 0. For U₀ it is 2∫χ₁Ψ + c∫α x × (e₃ × x), and both are 0: the first because Ψ changes sign with x₃, the second because ∫r⁴α dr = 0. Moving a motion with total momentum 0 doesn’t change this. Helicity: as long as η = 0 the parts never touch. In a mirror through a plane, v·ω and ω·curl ω change sign. The mirror x₃ → −x₃ turns V into −V, and the mirror through the middle of U₀ leaves it as it is, so both totals are 0. From η > 0 on the motion is even, ω is odd and curl ω is even, so both totals are 0 again.

**One start.** d(0) = z₁ and d′(0) = −1 for every Z, and for no zero as well. So λ(0), m(0) = A and ϑ(0) are the same, and v₀ depends on ν, M₀, z₁, z_{max}, S₀ and the whirls only. Up to z₁, or up to where the corner is rounded off, d doesn’t depend on Z, and neither does v. ∎

#### The next exact balances

For every n, (2.5) is an exact balance: H_n′ = −2νH_{n+1} + 2T_n. For n = 1 it is L3. For n ≥ 2 the ladder L4 keeps only an inequality of it, and the histories above break the equality. That can be repaired, as far up as you like.

**Theorem 1a.** Let a whole number N and a time T_e > z_{max} be given as well. Then Theorem 1 holds on 0 ≤ t ≤ T_e, with a start v₀ that depends on N and T_e too, and with F3 replaced by the exact balances of **all** the levels n = 1, 2, …, N:

    H_n′ = −2νH_{n+1} + 2T_n   at every t not in Z,   n = 1, …, N. (3.18a)

*Proof.* Use N pairs of small whirls instead of one. Choose sizes 1 ≤ μ₁ < … < μ_N and 2N little balls in the empty middle |x| < ½ that don’t meet. The sizes may be as large as needed, so there is room for them. Put μ_j U₀(μ_j x) into one ball of the j-th pair, moved there, and its copy turned over into the other, with the factors cos ϑ_j and sin ϑ_j. As before no H_n depends on any of the angles, and (3.7) and (3.8) hold with other numbers. The swirl b_λ has T_n = 0 for every n. The parts don’t touch, and T_n has 2n + 1 derivatives, an odd number. So

    T_n(F) = λ^{2n+1} t_n Σ_j μ_j^{2n+1} g(ϑ_j),   t_n = T_n(U₀) ≠ 0. (3.18b)

Keep Steps 4 and 5, with T* = max(z_{max} + 2, T_e) and with d = ½ from z + 1 up to T_e. Then (3.18a) asks for

    Σ_j μ_j^{2n+1} g(ϑ_j) = (½H_n′ + νH_{n+1}) / (t_n m³ λ^{2n+1}),   n = 1, …, N. (3.18c)

These are N linear equations for the N numbers g(ϑ_j). The μ_j² are different, so the equations have exactly one solution (Vandermonde), and it is at most C/A, because each right side is. So one A, large enough for N and T_e, keeps all of them at most ½, and the angles are smooth off Z. At t = 0 and up to z₁ nothing in (3.18c) depends on Z, so the start is one and the same. Step 7 and Step 9 go through as they stand. ∎

N has to be given first: here C depends on N, on T_e, on the sizes μ_j and on 1/|t_n| for n ≤ N, and nothing limits these for all n at once. And we stop at a finite time T_e because the ending of Step 8 is not worked out for more than one level.

#### The numbers c_n

**Proposition 1 (the true numbers are allowed).** If (2.3) is true for every flow, then the c_n grow at least like a fixed number above 1 to the power n. So (3.1) holds.

*Proof.* Take ν = 1 and look at the first moment of a flow, where (2.3) and (2.5) say

    2T_n(v) − H_{n+1}(v) ≤ c_n E(v)² H_n(v),   T_n(v) = −∫ (v·∇)v·(−∆)ⁿv dx, (3.19)

for every smooth start v that fades fast. Take a motion f whose Fourier transform is 0 for |ξ| ≥ 1, made of two narrow packets: one around ξ = ±(4/5)e₁ that moves along e₂, one around ξ = ±(4/5)e₂ that moves along e₃. Let g be the part of (f·∇)f with div g = 0. Near ξ = (4/5)(±1, ±1, 0), where |ξ| = 1.13…, it isn’t 0, and it moves along e₃ there. Let h be the part of g with 1.1 < |ξ| < 1.2, cut off smoothly, and take v = f − 1.2⁻ⁿh. The transforms of f and h don’t meet, so E(v), H_n(v) and H_{n+1}(v) stay limited as n grows. In T_n(v), the pair f, f against h gives at least 1.2⁻ⁿ·1.1²ⁿ times a fixed positive number. Everything against f is limited, as |ξ| < 1 there. Everything else against h has the factor 1.2⁻ⁿ twice and 1.2²ⁿ once. So c_n ≥ C⁻¹(1.21/1.2)ⁿ − C. ∎

**Proposition 2 (why their growth matters).** No history that obeys L2 and (2.3) with limited numbers, c_n ≤ c for all n, has a zero.

*Proof.* Write Φ(t) = ∫₀ᵗE². By L2 and (2.3) the terms with friction cancel in pairs, and

    M(t) = Σ_n (νt)ⁿ/n! · H_n(t)   has   M′ ≤ (c/ν³)E²M,   so   M(t) ≤ K(0) exp(cΦ/ν³). (3.20)

(Do it for the sum up to a fixed n first.) In Fourier terms M is the total of e^{νt|ξ|²}|û|², which is at least K exp(νtE/K), because the exponential of a mean is at most the mean of the exponentials. So νtE ≤ K ln(K(0)/K) + K cΦ/ν³ ≤ K(0)(1 + cΦ/ν³). For t ≥ t₀ > 0 this says E ≤ C(1 + Φ), so Φ′ = E² ≤ CE(1 + Φ), and ln(1 + Φ) grows by at most C∫E, which is limited. So Φ is limited, and there is no zero. ∎

So the growth of the numbers is what matters. If they stay limited, no zero gets through. If they grow like (n+1)⁸, any number of zeros does. In between we don’t know.

#### Three more laws, place by place

The seven laws are about totals over all of space. Three more say how fast anything can change at one place.

**L8. Readings.** Between zeros no fixed reading changes faster than a fixed rate. For every smooth φ with div φ = 0 that is 0 outside a bounded region,

    | d/dt ∫u·φ dx | ≤ ν K^{1/2} H₂(φ)^{1/2} + K max|∇φ|. (3.21)

**L9. Energy on the move.** Between zeros energy can’t get from place to place faster than the total of |u|³ allows. There is a number c₀, the same for every flow, such that for every smooth function ψ of place that is 0 outside a bounded region

    | d/dt ∫|u|²ψ dx + 2ν∫|∇u|²ψ dx − ν∫|u|²∆ψ dx | ≤ c₀ ∫|u|³ dx · max|∇ψ|. (3.22)

**L10. Spin on the move.** Between zeros squared spin changes at a place by friction, by stretching, and by moving. It can’t move faster than the total of |u||ω|² allows. For every ψ as in L9

    | d/dt ∫|ω|²ψ dx + 2ν∫|∇ω|²ψ dx − ν∫|ω|²∆ψ dx − 2∫ω·(ω·∇)u ψ dx | ≤ ∫|u||ω|² dx · max|∇ψ|. (3.22a)

*Proof.* For L8 multiply (1.1) by φ and add up by parts. For L9 multiply (1.1) by 2ψu. What stands between the bars is ∫(|u|² + 2p)u·∇ψ dx, and the total of |p|^{3/2} is at most a fixed number times the total of |u|³, by the inequality of Calderón and Zygmund. For L10 take the curl of (1.1), ω_t + (u·∇)ω = (ω·∇)u + ν∆ω, and multiply by 2ψω. What stands between the bars is ∫|ω|²u·∇ψ dx. ∎

**How strong they are.** On the right sides of (3.21), (3.22) and (3.22a) stand totals over all of space. The same proofs give more. In (3.21) only the places where φ isn’t 0 have to be added up. In (3.22) you can put the total of |u|³ + 2|p||u| over the places where ∇ψ isn’t 0 in place of c₀∫|u|³. In (3.22a) the total of |u||ω|² over those places is enough. Theorem 1b is about L8 to L10 as they stand here. Its histories break the stronger forms (section 4). Theorem 1d is about the stronger forms, with other histories.

The histories of Theorem 1 break L8 and L9: near a zero the whole tail changes its speed at once. Here are others that don’t. In them energy goes from larger copies to smaller ones, and it takes its time.

**Theorem 1b.** Let ν > 0 and c₀ > 0 be given, and numbers c₁, c₂, … > 0 with

    q²ⁿ (n+1)⁹ ≤ M₀ c_n   for every n, with one q > 1 and one M₀. (3.23)

There is one smooth motion v₀, with div v₀ = 0 and at rest outside a bounded region, from which there are histories that obey **all ten laws** and have no zero; exactly n zeros, for every whole number n; and infinitely many. Those with a zero are all the same up to the first one. And for any time before it there is one without zeros that is the same as they are up to that time.

By Proposition 1 the true numbers c_n meet (3.23), with any q whose square is below 1.21/1.2.

*Proof.* **The idea.** L4, L8 and L9 are inequalities, and in each of them the right side has a higher power of the speed than the left. So for a motion that keeps its rates in step with its sizes, one large speed meets them all. In L10 that’s true of every term but one: stretching has the same power of the speed as the right side. So there the whirl itself has to help. A swirl around an axis stretches nothing, at no place. We take a whirl that is nearly all swirl. The two exact laws, L2 and L3, are met by friction and by the angle. (In this proof k, P, R, κ, χ, ε, a and M are new letters. The order of choice is: q, then B, then τ, then k, then ε, and A last.)

**The whirl.** Take a(x) = α(|x|)(e₃ × x) from Step 2, with an α for which ∫r⁶α dr isn’t 0 as well. (Take α = (1 − κ′r²)β with β ≥ 0 and κ′ chosen for ∫r⁴α dr = 0. Then ∫r⁶α dr < 0, by the inequality of Cauchy and Schwarz.) That’s the swirl. And take a new small part that stretches:

    M = curl(χ₁Ψ′),   Ψ′ = ⅓(x₂x₃, −2x₁x₃, x₁x₂),   curl Ψ′ = (x₁, 0, −x₃). (3.23a)

For a small number ε > 0 put U₀ = a + εM. The mirror x₁ → −x₁ turns a into −a and leaves M as it is. So H_n(U₀) = H_n(a) + ε²H_n(M), and T_n(U₀) has no part with one a or with three. Swapping x₁ and x₃ turns M into −M, so T_n(M) = 0. What’s left has two a’s and one M. Where a lives, M is the linear motion D′x with D′ = diag(1, 0, −1), and a is the same all around the line along e₃. So all that’s left of D′ is its mean around that line, and that’s ½D with the D of Step 2. So by (3.3a)

    T_n(U₀) = ½ε J_n   for every n ≥ 1, (3.23b)

and it’s never 0. The mirror x₃ → −x₃ leaves U₀ as it is, so its helicity and ∫ω·curl ω are 0. And its angular momentum is 0, because ∫r⁴α dr = 0 and ∫χ₁Ψ′ dx = 0.

Move U₀ and make it smaller as before, but now with its centre on the line through 0 along e₃. That multiplies each T_n by a number that isn’t 0. Put s = S(U₀). So every swirl below turns around this one line, and the whole motion is still not symmetric around it. (That’s on purpose. A flow that starts symmetric around a line stays symmetric up to its first zero, and then the largest value of ρ|u_ϑ|, the distance from the line times the speed around it, never grows. Symmetric histories of this kind would break that.) For 0 < ε ≤ 1 the ratio u₁/u₀, and with it the number R below, stays between two fixed numbers above 0. That’s all that the choices of τ, k and the numbers in (3.27) use of the whirl. So these can be made once for all these ε.

**Copies of it.** Let B be the ball of U₀. Put μ_j = q^j for j = 0, 1, 2, …. For this q make B so small that the balls B/μ_j and −B/μ_j, for all j, don’t meet. (Its radius has to be less than (q−1)/(q+1) of its distance from 0.) With numbers a_j ≥ 0 and angles ϑ_j that change in time, and p_j = a_j², put

    v(t, x) = A Σ_j a_j W_j,   W_j(x) = μ_j U_{ϑ_j}(μ_j x). (3.24)

The copies never touch, and copy j lies in |x| < 1/μ_j. By (3.5)

    H_n(v) = A² u_n Σ_j p_j μ_j^{2n−1},   S(v) = A³ s Σ_j a_j³ μ_j³ g(ϑ_j), (3.25)

and u_{n+1} ≤ M(n+1)⁸ u_n, by the proof of (3.8). C and c stand for numbers above 0 that depend on ν, c₀, M₀, q and the whirl (with its ε) only, and not on A, n, t or the history. Those in (3.27) don’t depend on ε either.

**How the energy moves.** Put R = 2νu₁/u₀. The energy of copy j is p_j/μ_j, up to the factor A²u₀/2. Every copy loses its own part to friction, and a copy can hand energy to another:

    (p_j/μ_j)′ = −R μ_j² (p_j/μ_j) + what it gets − what it gives. (3.26)

What one gives another gets. So Σ p_j/μ_j has the rate −RΣ p_jμ_j, and that says K′ = −2νE, exactly.

Let κ(s) go smoothly from 0 to 1 for 0 ≤ s ≤ 1, with all derivatives 0 at both ends, let P = q/(q−1), and let τ > 0 be small. Three things can happen, one after the other.

- *Passing on from J*, for the time τ/μ_J², starting at some time t₁. Copy J gives to copy J+1, at such a rate that p_{J+1}(t) = e^{−Rμ_{J+1}²(t−t₁)} ( p_{J+1}(t₁) + Pκ² ), with κ read at s = (t−t₁)μ_J²/τ. So p_J loses at most P/q to copy J+1. Then J+1 passes on in the same way, and so on without end. The times add up to τμ_J⁻²/(1−q⁻²), and **at the end of them there is a zero**.
- *Friction only.* Nobody gives anything, and p_j falls like e^{−Rμ_j²t}.
- *Starting again at J*, for the time τ/μ_J². Copy J−k gives to copy J in the same way, so that p_J gains Pκ². Here k is a fixed whole number. Copy J−k loses at most Pq^{−k} from p_{J−k}.

**The histories.** At the start p_j = 1 for j < k, p_k = P, and p_j = 0 for j > k. Pass on from k without end: that gives the first zero, z₁. From then on friction only, for the time 1/μ_{k+1}². Start again at k+1, and pass on without end: the second zero. In general, after the i-th zero there is friction only for the time 1/μ_{k+i}², then a new start at k+i. The gap between the i-th zero and the next is Θ/μ_{k+i}² long, with Θ = 1 + τ + τ/(1−q⁻²). For n zeros stop starting again after the n-th. For infinitely many never stop: the zeros pile up at one time, which is a zero as well, and after that there is friction only. For none, pass on from k up to some J, as large as you like, and from then on friction only.

**The sizes stay between fixed numbers.** Let Λ(t) be μ_J while J passes on or starts again. With friction only, since a time t₀, let Λ = (t−t₀)^{−1/2}, or μ_J if that is smaller and the passing on stopped at J. For τ small enough and k large enough

    c ≤ p_j if μ_j ≤ Λ,   p_j ≤ C for every j,   p_j ≤ C e^{−Rμ_j²/Λ²} if μ_j > qΛ. (3.27)

*Above.* A copy gets P at most once between two zeros, and before it gets it again friction has multiplied it by e^{−R} at least once. So p_j ≤ P/(1−e^{−R}). *Below.* When J begins to pass on, p_J is at least Pe^{−Rq²τ}. So when it has passed on, p_J is at least e^{−Rτ}(Pe^{−Rq²τ} − P/q), which is at least ½ for small τ, because P − P/q = 1. From then until the next zero friction takes only a fixed part, since the times left are at most τμ_J⁻²/(1−q⁻²). A copy j < k+i isn’t touched in the i-th gap, except that it may be the one that gives for the new start. Friction multiplies it there by e^{−RΘμ_j²/μ_{k+i}²}, and over all such i the exponents add up to at most RΘ/(q²−1). That leaves every p_j above one number that doesn’t depend on k. And each copy gives for a new start at most once, because k+i−k = i. So k can be chosen so large that the gift takes at most half. *The last part* holds because friction only has lasted at least Λ⁻² since those copies were last touched, or they are still 0.

From (3.27), for every n ≥ 1,

    Σ p_jμ_j^{2n+1} ≤ C(n+1) Λ² Σ p_jμ_j^{2n−1},   so   H_{n+1}(v) ≤ C(n+1)⁹ Λ² H_n(v). (3.28)

For the copies with μ_j² ≤ C′(n+1)Λ² that is clear. Beyond them p_j is e^{−Rμ_j²T} times a number between c and C, with one T ≥ Λ⁻². Going from one copy to the next multiplies p_jμ_j^{2n+1} by at most (C/c) q^{2n+1} e^{−R(q²−1)C′(n+1)}, which is below ½ for large C′. So the sum beyond is at most twice its first term, and there μ_j² ≤ q²C′(n+1)Λ², because Λ ≥ 1.

**The angles (F3).** Take a smooth N(t) with Λ/q ≤ N ≤ Λ and |N′| ≤ CN³ (k ≥ 1, so N ≥ 1; it runs one copy behind, and it is just μ_J when J has passed on), and a smooth χ with χ(y) = 1 for 1/q ≤ y ≤ 1 and χ(y) = 0 for y ≤ 1/q² and for y ≥ q. Put g(ϑ_j) = γ(t) χ(μ_j/N), with

    γ = (E′ + 2νH₂) / (2sA³ Σ_j χ(μ_j/N) a_j³ μ_j³). (3.29)

That is F3. The top is at most CA²N³, by (3.25) to (3.27), and the bottom at least cA³N³, because some μ_j lies between N/q and N. So |γ| ≤ C/A, and for large A every angle is there and smooth. The copies much larger than 1/N keep ϑ_j = π/4. And |ϑ_j′| ≤ CN².

**The ladder (F4).** Only a copy that gets energy makes H_n grow. Its p rises at most at the rate CΛ², and its μ is at most q times that of a copy with p ≥ c. With (3.28) and E ≥ cA²Λ

    (H_n′ + νH_{n+1}) / H_n ≤ C q²ⁿ (n+1)⁹ Λ²,   (c_n/ν³) E² ≥ c c_n A⁴ Λ². (3.30)

By (3.23) one large A is enough for every n.

**Readings (L8).** The total of U₀ over space is 0. So ∫W_j·φ dx is at most Cμ_j⁻³ max|∇φ|, and so is the same with the ϑ-derivative of W_j. The rate of a reading is therefore at most CA max|∇φ| times Σ_j (|a_j′| + a_j|ϑ_j′|) μ_j⁻³. Friction gives a_j′ = −½Rμ_j²a_j, and Σ μ_j⁻¹ is finite. The rest concerns only copies with μ_j ≥ cΛ, where the rates are at most CΛ². So the whole is at most CA max|∇φ|, and K max|∇φ| is at least cA² max|∇φ|. For large A that is L8.

**Energy on the move (L9).** For constant ψ the left side of (3.22) is |K′ + 2νE| = 0. So ψ may be replaced by ψ − ψ(0), which on copy j is at most max|∇ψ|/μ_j. The terms of copy j are then at most CA²( |p_j′|/μ_j² + p_j|ϑ_j′|/μ_j² + p_j ) max|∇ψ|, where the term with ∆ψ has been written as ν∫∇|v|²·∇ψ. Added up that is at most CA²(1 + Σp_j) max|∇ψ|. And ∫|v|³ ≥ cA³ Σ a_j³ ≥ c′A³(1 + Σ p_j), by (3.27). For large A that is L9.

**Spin on the move (L10).** For a motion w with spin ω put

    Str(w) = ∫ |ω·(ω·∇)w| dx,   Mov(w) = ∫ |w||ω|² dx. (3.30a)

For a swirl around an axis Str = 0 (Step 1). So as ε → 0, Str(U₀) goes to Str(a) = 0 and Mov(U₀) goes to Mov(a) > 0. Choose ε so small that

    Str(U₀) ≤ ⅛ Mov(U₀). (3.30b)

For constant ψ the left side of (3.22a) is |E′ + 2νH₂ − 2S| = 0, by F3. So again ψ may be replaced by ψ − ψ(0), which on copy j is at most max|∇ψ|/μ_j. *Stretching.* On copy j, Str is A³a_j³μ_j³(cos³ϑ_j + sin³ϑ_j)Str(U₀), and Mov is A³a_j³μ_j²(cos³ϑ_j + sin³ϑ_j)Mov(U₀). So the stretching term is at most 2Σ_j Str_j/μ_j · max|∇ψ| ≤ ¼ Mov(v) max|∇ψ|. *The other terms* of copy j are at most CA²( |p_j′| + p_j|ϑ_j′| + p_jμ_j² ) max|∇ψ|, where the term with ∆ψ has been written as ν∫∇|ω|²·∇ψ. By (3.27) they add up to at most CA²Λ² max|∇ψ|. And Mov(v) ≥ cA³Σa_j³μ_j² ≥ c′A³Λ², because some μ_j lies between Λ/q and Λ. So for large A they are at most ¼ Mov(v) max|∇ψ| too. That is L10, with room to spare.

**The ending.** When friction only has lasted for the time 1/μ_k² after the last zero, or after the passing on stopped, let the rates change smoothly from −Rμ_j²p_j to −Ωp_j, with Ω = RΣp_jμ_j / Σ(p_j/μ_j), the same for every copy. Both keep K′ = −2νE. From then on use Step 8 with F = Σ a_jW_j, which is even when every ϑ_j is π/4, and with (3.28) in place of (3.8). Until plain friction takes over, the rates of v are at most CA at a fixed size, and what lies far out is small, so L8 and L9 hold as before. After that v_t = ν∆v. Then the first term on the right of (3.21) is enough for L8, and the left side of (3.22) is 0.

*L10 in the ending.* As long as the copies keep their form, (3.30b) does it as before. Once friction has made F into F^σ, they spread and run into each other. What we need then is

    ∫ |x| |ω·(ω·∇)F^σ| dx ≤ ⅛ Mov(F^σ)   for every σ ≥ 0. (3.30c)

Both sides change in the same way when F^σ is made finer or faster. Here every ϑ_j is π/4, so F = F_a + εF_M, where F_a collects the swirls a and F_M the parts M. All the swirls turn around one line, and friction keeps it so. So for F_a^σ alone the left side of (3.30c) is 0, and for F^σ it has the factor ε. What’s left to show is that nothing else gets in the way for large σ or for special lists of numbers a_j. *Large σ.* The transform of a is (e₃ × ξ) times a function of |ξ| that starts with |ξ|², because ∫r⁴α dr = 0 and ∫r⁶α dr isn’t 0. Put a at the place b on the line and add the same turned over, a(x − b) + a(−x − b) = a(x − b) − a(x + b). That gives one more factor sin(ξ·b). So the transform of F_a starts with a fixed number times ξ₃|ξ|²(e₃ × ξ). That number is a sum over the copies of a_jμ_j⁻⁶ times one and the same number, so it isn’t 0. The transform of M starts with the third power of ξ, and M is odd too. So the transform of F_M starts with the fourth power as well, or later. So F_a^σ and F_M^σ both go to fixed forms as σ → ∞, when they are read at the size √σ and multiplied by σ^{7/2}, and the form of F_a isn’t 0. *All lists.* By (3.27) the lists (a_j) at the start of the ending, up to a common factor, lie in a compact set that doesn’t depend on ε: of the p_j, the first k + 1 lie between two fixed numbers above 0, the next one is at most a fixed number, and the rest fall like e^{−Rμ_j²/μ_k²}, with R between two fixed numbers. So over all σ from 0 to ∞ and all these lists, at the size √(1+σ), everything in (3.30c) stays limited, and Mov(F_a^σ) stays above a fixed number: it is never 0, because F_a^σ isn’t at rest. So (3.30c) holds for small ε. Take such an ε. The term with stretching is then at most ¼ Mov(v) max|∇ψ| (S = 0, so ψ may be replaced by ψ − ψ(0)). The other terms are at most CA² max|∇ψ| until plain friction takes over, against Mov(v) ≥ cA³. After that they are 0.

**The rest.** F1: near a zero only copies with large μ_j change, and they hold little energy. F2: K has no jump, its rate is −2νE off Z, and Z is a list. F5 follows from F4 as in Step 9. F6: by (3.27) E ≥ cA²Λ, and ∫|v|³ is at least cA³ times the number of copies with μ_j ≤ Λ. Both pass every number at every time of Z. F7 holds for every copy by what stands under “The whirl”, and in the ending by Step 9. And A can be chosen once for all the histories, so the start is the same. ∎

Theorem 3 (b) in section 5 holds with ten laws as well, from the start v₀ of Theorem 1b. Start again at any rising list of copies J₁ < J₂ < … with J_i ≥ k+i in place of k+i, and the gaps are as short as you like.

**What it says.** L8 to L10 limit how fast things change at a place. That doesn’t rule out a zero. Each step is smaller and takes less time than the one before, and infinitely many of them fit into a finite time. What they don’t say is which way the energy and the spin go. In these histories they get from one copy to the next across a place where the fluid is at rest, and for a new start they skip k sizes at once. In a flow energy gets into a region only through its surface. In the histories of Theorem 1d it does so too.

Which sets of times the ten laws allow, we don’t know. Theorem 1 gives exactly Leray’s sets for the seven.

**Theorem 1c (exact balances too).** Let a whole number N and a time T_e > 0 be given as well. Then there is a start v₀, which depends on N and T_e too, for which Theorem 1b holds on 0 ≤ t ≤ T_e, with all the zeros before T_e, and with the exact balances (3.18a) of **all** the levels n = 1, …, N in place of F3.

*Proof.* Up to the last zero, every time in the proof of Theorem 1b is μ_k⁻² times a number that depends on q and τ only, and τ is chosen before k. The last zero comes no later than μ_k⁻²( τ/(1−q⁻²) + Θ/(q²−1) ). Any larger k serves as well. So a larger k brings every zero before T_e. By (3.23b) T_n(U₀) isn’t 0 for any n. Call it t_n. The copies don’t touch, and turning one over changes the sign of T_n. So

    T_n(v) = A³ t_n Σ_j a_j³ μ_j^{2n+1} g(ϑ_j).   (3.30d)

Now the N copies just behind the front share the work. Take k ≥ N + 1 and N(t) as before (call it Y here), χ(y) = 1 for q⁻ᴺ ≤ y ≤ 1, and χ(y) = 0 for y ≤ q⁻ᴺ⁻¹ and for y ≥ q. With y_j = μ_j/Y put g(ϑ_j) = χ(y_j) Σ_i γ_i y_j^{2i−2}, i = 1, …, N. Then (3.18a) asks for

    Σ_i Γ_{ni} γ_i = (H_n′ + 2νH_{n+1}) / (2 t_n A³ Y^{2n+1}),   Γ_{ni} = Σ_j χ(y_j) a_j³ y_j^{2n+2i−1},   n = 1, …, N.   (3.30e)

Γ is symmetric, and Σ Γ_{ni} z_n z_i = Σ_j χ(y_j) a_j³ y_j³ (Σ_i z_i y_j^{2i−2})². There are N different y_j between q⁻ᴺ and 1, since Y ≥ μ_k/q ≥ qᴺ, and their a_j³ are at least c. A polynomial in y² of degree N − 1 can’t be 0 at N of them. So Γ has an inverse, and it is limited by a fixed number. The right sides are at most C/A, by (3.25) to (3.27). So every angle is there and smooth for large A, and |ϑ_j′| ≤ CY² as before. Nothing else in the proof of Theorem 1b uses how the angles are chosen. After the last zero let the rates change to −Ωp_j as in the ending, and keep the form of the motion up to T_e. In that time E falls by a fixed factor at most, so one A, large enough for T_e too, still meets L4 and L8 to L10. At the start nothing in (3.30e) depends on the history. ∎

As in Theorem 1a, N has to be given first, and the ending after T_e is not worked out for more than one level.

#### The ten laws, place by place

L8, L9 and L10 have totals over all of space on their right sides. A real flow keeps more than that. Only the places where φ or ψ changes have to be added up:

**L8, local.** For every smooth φ with div φ = 0 that is 0 outside a bounded region, with Dφ = ½(∇φ + ∇φᵀ) and |Dφ| the root of the sum of its squares,

    | d/dt ∫u·φ dx − ν∫u·∆φ dx | ≤ ∫ |u|² |Dφ| dx. (3.31)

**L9, local.** For every smooth ψ that is 0 outside a bounded region

    | d/dt ∫|u|²ψ dx + 2ν∫|∇u|²ψ dx − ν∫|u|²∆ψ dx | ≤ ∫ (|u|³ + 2|p||u|) |∇ψ| dx. (3.32)

**L10, local.** For every such ψ

    | d/dt ∫|ω|²ψ dx + 2ν∫|∇ω|²ψ dx − ν∫|ω|²∆ψ dx − 2∫ω·(ω·∇)u ψ dx | ≤ ∫ |u||ω|² |∇ψ| dx. (3.33)

(p is the pressure that goes to 0 far away.)

*Proof.* As for L8 to L10. What stands between the bars is ∫Σu_iu_j∂_iφ_j dx, ∫(|u|² + 2p)u·∇ψ dx and ∫|ω|²u·∇ψ dx. ∎

They say that, friction aside, momentum, angular momentum, energy and squared spin get from place to place only where the fluid moves, and no faster than the flow could bring them. Each local law gives the law with totals, L8, L9 and L10.

**Theorem 1d.** Let ν > 0 and 0 < δ ≤ 1 be given, and numbers c₁, c₂, … > 0 with (3.1). There is one smooth motion v₀, with div v₀ = 0 and at rest outside a bounded region, from which there are histories that obey L1 to L7 and **the local laws (3.31), (3.32) and (3.33)**, and have no zero; exactly n zeros, for every whole number n; and infinitely many. Those with a zero are all the same up to the first one. And for any time before it there is one without zeros that is the same as they are up to that time.

More is true. At every time that isn’t a zero there are a symmetric table T of 3 × 3 numbers at each place and two motions F and Q with

    v_t − ν∆v = div T,   |T| ≤ δ|v|²   at every place, (3.34)
    ∂_t|v|² + 2ν|∇v|² − ν∆|v|² = div F,   |F| ≤ δ|v|³   at every place, (3.35)
    ∂_t|ω|² + 2ν|∇ω|² − ν∆|ω|² − 2ω·(ω·∇)v = div Q,   |Q| ≤ δ|v||ω|²   at every place. (3.36)

So the local laws hold with the factor δ on the right, as small as you like, and the pressure isn’t needed. Take δ ≤ c₀, and L9 holds too, for any c₀ > 0 that is given. (3.34) and (3.35) even hold when they are added up over time across a zero, because v has no jump there in the sense of ∫|·|², and the total of |v|³ over space and time is finite.

There is a fourth one, for the helicity:

    ∂_t(v·ω) + 2νΣ∂_iv·∂_iω − ν∆(v·ω) = div J,   |J| ≤ δ|v|²|ω|   at every place. (3.36a)

In a flow J is −(v·ω)v − (p − ½|v|²)ω.

“Obey L1 to L7” means F1 to F7 of section 3. (3.31) follows from (3.34) by parts: ∫div T·φ = −∫Σ T_{ij} ∂_iφ_j, and T is symmetric, so only Dφ matters. (3.32) and (3.33) follow from (3.35) and (3.36) in the same way.

**The idea.** In Theorem 1b energy jumped across places at rest. So here the fluid moves wherever energy has to cross. A whirl with a speed of about A/r fills the space around 0. Energy and spin may get through it at every size r, at a rate that grows like A³, while all that’s needed grows like A². So with one large A there’s room, place by place. For r ≤ 4K₂, where everything happens, only on one line and one plane is it at rest. What has to be done with care is the way the right sides go to 0 there, and at the places where the spin is 0.

#### Theorem 1d, step 1. Swirl, and what pushes it

Take ν = 1. (If v is a history for ν = 1, then νv(νt, x) is one for ν, with the same numbers c_n.) Write r = |x|, ρ for the distance from the line along e₃, θ for the angle from that line, φ for the angle around it, and z = x₃. The swirl is

    a(t, x) = z h(t, r) (e₃ × x),   so   |a| = ρ|z|h, (3.37)

with h > 0 to be found. With ∆₇h = h″ + 6h′/r, which is the Laplacian of a function of r in seven directions, ∆a = z(∆₇h)(e₃ × x). So

    a_t − ∆a = g_a := z γ(t, r)(e₃ × x),   γ = h_t − ∆₇h. (3.38)

We call γ the push. If γ = 0 the swirl changes by friction only. For two swirls with h and k, ∫a·a_k dx = c₀∫hk r⁶dr, with c₀ = 8π/15. The spin of *a* is

    ω_r = h r(3cos²θ − 1),   ω_θ = −(3h + rh′) r sinθ cosθ, (3.39)

and the spin of g_a is the same with γ in place of h. (ω·∇)a·ω = 0 at every place, as in Step 1 of Theorem 1.

To the swirl we add a small part b that stretches. The motion is v = Aa + b, with a number A chosen last. b lives in two rings close to the middle, one above and one below the plane z = 0. Write λ(t) for 1/(the size of the core), and

    w(r) = min(λ³, r⁻³). (3.40)

**The ring.** Let ϱ₀ > 0 be a small number, chosen in step 3. Let

    M = curl( j(r) Θ(θ) η(φ) e_φ ), (3.41)

- with j(r) = exp(−1/(r − ϱ₀/2) − 1/(ϱ₀ − r)) for ϱ₀/2 < r < ϱ₀, and 0 elsewhere;
- with a smooth Θ that is 0 outside π/8 < θ < 3π/8 for θ ≤ π/2, with Θ(π − θ) = −Θ(θ), and with

    ∫₀^{π/2} Θ sin²θ cosθ dθ = 0,   ∫₀^{π/2} Θ sin²θ cos³θ dθ ≠ 0; (3.42)

- with a smooth η ≥ 0, not 0, even, with period 2π/3, and 0 for π/7 ≤ |φ| ≤ π/3.

Θ and η are built from e^{−1/x}, like j. Let M′ be M turned by 60° around e₃, times −1. For an angle ϑ put M_ϑ = cosϑ M + sinϑ M′, and

    b(t, x) = σ(t) B λ M_ϑ(λx),   0 ≤ σ ≤ 1, (3.43)

with a number B chosen after all sizes and before A. This b has the following properties.

- (a) *Right angles.* b has no part along e_φ, and *a* has only that part. M and M′ are never both different from 0 at one place. So |v|² = A²|a|² + |b|². And (−∆)ⁿa is a swirl again, so H_n(v) = A²H_n(a) + H_n(b), with H_n(b) = σ²B²λ^{2n−1}h_n and h_n = H_n(M) for every ϑ.
- (b) *Mirrors.* The mirror x₂ → −x₂ leaves b as it is and turns *a* into −a. So does the mirror z → −z. Both together, a turn by 180° around e₁, leave v as it is. So the upper and the lower half of space always have the same totals.
- (c) *Helicity.* ∫b·curl b = 0 and ∫curl b·curl curl b = 0 by a mirror. a·curl a = 0 and curl a·curl curl a = 0 at every place. What is left of ∫v·ω is 2A∫b·curl a = −2A∫(jΘη e_φ)(λx)·∆a dx, up to a factor, and it is 0 by the first half of (3.42). In the same way ∫ω·curl ω = 0, with ∆²a.
- (d) *Momentum.* b is a curl, so its total momentum is 0. Its angular momentum is twice the total of its potential. The φ-part e_φ has no part along e₃, and its parts along e₁ and e₂ add up to 0 against a function with period 2π/3. So the angular momentum is 0, in the upper half and in the lower half by itself. The momentum and the angular momentum of *a* are 0 because a(ρ, −z) = −a(ρ, z).
- (e) *A symmetric table.* Let Ψ = ψ(r, θ)η(φ)e_φ with such an η. There is a symmetric T, 0 outside the ring filled out all around (r and θ where ψ ≠ 0, every φ), with div T = curl Ψ. Put B_{jm} = (e_φ)_j ρψ ∫₀^φ η (e_φ)_m dφ′. This is well defined because η(e_φ)_m adds up to 0 over the full turn, and Σ_j ∂_jB_{jm} = Ψ_m. Then T_{ij} = Σ_{lm} (ε_{ilm} ∂_lB_{jm} + ε_{jlm} ∂_lB_{im}) is symmetric, and Σ_j ∂_jT_{ij} = (curl Ψ)_i, since Σ_{jl} ε_{jlm} ∂_j∂_l = 0.
- (f) *Stretching.* S(Aa + b) = A²S₂(a, b) + S(b), where S₂ collects the terms with two *a*'s and one b: the others are 0, as S(a) = 0 and the mirror x₂ → −x₂ changes the sign of every term with one a. Next, S(b) = σ³B³λ³(cos³ϑ − sin³ϑ)S(M), because M′ has the opposite stretching and doesn’t touch M.

**The formula for S₂.** Use S(v) = ∫((v·∇)v)·∆v = ∫(ω × v)·∆v, and collect the terms with one b:

    S₂(a, b) = ∫ X·b dx,   X = ∆((a·∇)a) + ∆a × ω_a = z(∆₇h)∇(ρ²zh) − ∆(ρz²h²e_ρ).

(The term (ω_b × a)·∆a is 0, since ∆a lies along a.) So for b = M it is ∫jΘη (curl X)_φ dx. One line of differentiation in r and θ gives

    (curl X)_φ = sinθ cosθ ( c₂(r) + c₄(r)(7cos²θ − 3) ),
    c₄ = (r/7)( r²hh‴ + 2rhh″ − 2hh′ − 7r²h′h″ − 22rh′² ). (3.44)

By (3.42) c₂ drops out, and what’s left is ∫jc₄r²dr times a number that isn’t 0. M′ gives the opposite. So if a(x) = λâ(λx), where â belongs to H, h(r) = λ³H(λr), then

    S(v) = λ³( A²σB s[H] x + σ³B³ S(M) x(3 − x²)/2 ),   x = cosϑ − sinϑ, (3.45)

with s[H] = c₅∫j c₄[H] r²dr, c₅ ≠ 0. (cos³ϑ − sin³ϑ = x(3 − x²)/2.) Near r = 0, for H = P + Qr² + Rr⁴ + …, (3.44) gives

    c₄[H] = −(4/7) r⁴ ( 29Q² − 10PR + O(r²) ). (3.46)

#### Theorem 1d, step 2. The clock, the push, and the size of everything

**A round.** A round of size 1/μ starts at a time T₀ from a given h(T₀, ·) = Z, which is close to r⁻³ near 0. It ends with a zero at T₁ = T₀ + 3/(2μ²). First there is friction only, for the time 1/μ². Then put

    λ(t) = (2(T₁ − t))^{−1/2},   so   λ′ = λ³,   and λ runs from μ to ∞.   Write ℓ = λ/μ. (3.47)

What happens depends on ℓ. Dots are derivatives in ℓ. All the switches are smooth, and flat at their ends:

- for 1 ≤ ℓ ≤ 2 the ring comes in: σ goes from 0 to 1, and it stays 1. Near ℓ = 1 let σ = e^{−1/(ℓ−1)};
- for 2 ≤ ℓ ≤ 3 a number ζ goes from 0 to 1, and stays there;
- for 3 ≤ ℓ ≤ 4 a number η̄ goes from 0 to 1, and stays there.

Let G₀, G₁, G₂, χ be smooth functions with

    G₀(y) = 1 for y ≤ 1,  y⁻³ for y ≥ 2, positive;   G₁(y) = y²/14 for y ≤ 1,  0 for y ≥ 2,  G₁ ≥ 0;
    G₂(y) = y⁴ for y ≤ y₀,  0 for y ≥ 2y₀,  0 ≤ G₂ ≤ (2y₀)⁴;   χ(y) = 1 for y ≤ 4,  0 for y ≥ 8,  0 ≤ χ ≤ 1,

built from e^{−1/x²}, so that the n-th derivative of each is at most C^{n+1}(n!)^{3/2}. Put

    N(t, r) = λ³ ( η̄G₀(λr) + (3η̄ + ℓη̄˙)G₁(λr) − ζG₂(λr) ) χ(μr),   g = N_t − ∆₇N. (3.48)

So N builds a new core with a tail r⁻³. By the choice of the factor of G₁, **g(t, 0) = 0**: N_t(t, 0) = λ³·λ²(3η̄ + ℓη̄˙), and ∆₇(r²/14) = 1. Since g is smooth and even in r, g = O(r²) near 0.

The energy for this comes from farther out. We call that the transfer. Take a smooth Π ≥ 0 that is 0 outside [1, 2], built from e^{−1/x²}, with ∫Πr⁵dr = 1, and put Π_R(r) = R⁻⁶Π(r/R), so that ∫Π_Rr⁵dr = 1. With two large numbers 16 ≤ K₁ < K₂ let

    γ = g − p₁Π_{R₁} − p₂Π_{R₂},   R₁ = K₁/λ(t),   R₂ = K₂/μ, (3.49)

where p₁(t) and p₂(t) are fixed at each moment by two conditions:

    ∫γ r⁵ dr = 0, (3.50)
    c₀A² ∫hγ r⁶ dr + ∫b·(b_t − ∆b) dx = 0. (3.51)

(3.50) says that the push has no turning effect on the upper half of space. Since a·(b_t − ∆b) and b·g_a add up to 0, (3.51) is ½K′ + E = 0, the energy balance L2. Its last term is a given function of time, at most CB²λ(σ² + σ|σ̇|): by (a) it is ½(σ²B²h₀/λ)′ + σ²B²h₁λ.

Then h solves h_t = ∆₇h + γ with h(T₀) = Z. So

    h = h_Z + N − D,   h_Z = friction only, from Z,   D_t = ∆₇D + p₁Π_{R₁} + p₂Π_{R₂},   D = 0 at ℓ = 1. (3.52)

D is the dent that the transfer leaves.

**Constants.** C, c > 0 stand for numbers that depend only on the functions G_i, χ, Π and the switches. C_K may depend on K₁ and K₂ too, C_B on B as well. None depends on A, n, t, μ or the round.

**Lemma 1 (sizes).** There are numbers ε₁ > 0 (small) and κ₀ (large) that depend on y₀ only, such that the following holds if K₁ and then K₂ are large enough, κ₁ ≥ κ₀ + 8K₂, and A is large. Suppose

    |Z| ≤ 10r⁻³ for all r,   |Z − r⁻³| ≤ ε₁r⁻³ for r ≤ κ₁/μ. (3.53)

Then for ℓ ≥ 1:

- (i) cw ≤ h ≤ Cw for r ≤ 4K₂/μ;
- (ii) |p₁| ≤ CK₁²/λ, |p₂| ≤ CK₁²/μ, and |D| ≤ ε min(r⁻³, (4K₂/μ)²r⁻⁵) with ε = C(1/K₁ + K₁²/K₂³);
- (iii) |γ| + |rγ′| ≤ C_K r w², |rh′| ≤ C_K w for r ≤ 4K₂/μ, and γ = 0 for r ≥ 2K₂/μ;
- (iv) on λr ≤ y₀ the function H of h = λ³H(λr) is even and smooth, its first eight derivatives are at most C, and 29Q² − 10PR ≥ c there.

*Proof.* *The part h_Z.* Let V_s be r⁻³ after friction only for the time s. It is s^{−3/2}V(r/√s), with V(r) = k₀·₁F₁(3/2; 7/2; −r²/4), k₀ = 1/(8Γ(7/2)), and

    V = k₀( 1 − (3/28)r² + (5/672)r⁴ − … ),   29(3/28)² − 10·5/672 = 0.258… > 0. (3.54)

r⁻³ has ∆₇r⁻³ = −6r⁻⁵ < 0. So friction only makes it smaller, and V_s ≤ min(r⁻³, s^{−3/2}). For 1 ≤ sμ² ≤ 3/2 and r ≤ κ₁/(2μ), h_Z = V_s + an error that is at most ε₁V_s + C(μ/κ₁)³e^{−κ₁²/30}: what (3.53) doesn’t cover starts at r = κ₁/μ, at least κ₁/(2μ) away. The k-th derivatives of the error are at most C_kμ^{3+k}(ε₁ + κ₁⁻³) for r ≤ 1/μ. So for small ε₁ and large κ₀, h_Z lies between c and C times min(μ³, r⁻³) for r ≤ κ₁/(2μ). Here we use V_s ≥ c min(μ³, r⁻³).

*The part N.* N ≥ −λ³(2y₀)⁴ for λr ≤ 2y₀, and N ≥ 0 elsewhere. And N ≤ Cw. For ℓ ≤ 4, λ³ ≤ 64μ³. So for small y₀ the negative part is at most ¼h_Z. For ℓ ≥ 4, N ≥ cw for r ≤ 4/μ (y₀ is small), and for r ≥ 4/μ h_Z ≥ cr⁻³. So h_Z + N lies between c and C times w.

*The push g.* For λr ≤ 2 it is λ⁵ times a smooth function of λr with limited derivatives that is O((λr)²). For λr ≥ 2 it is (η̄)_t r⁻³χ(μr) − η̄∆₇(r⁻³χ(μr)). The first term is there for ℓ ≤ 4 only, where it is at most Cμ²r⁻³ ≤ Cr⁻⁵, as r ≤ 8/μ. So

    |g| + |rg′| ≤ C r w²,   g = 0 for r ≥ 8/μ. (3.55)

*The transfer.* As long as |D| ≤ half of the lower limit for h_Z + N, (i) holds. Then ∫hΠ_Rr⁶dr is a mean of hr over [R, 2R], so it lies between c/R² and C/R² for R = R₁, R₂. Write e₁, e₂ for the two. (3.50) and (3.51) read

    p₁ + p₂ = ∫g r⁵ dr,   p₁e₁ + p₂e₂ = ∫hg r⁶ dr + (at most C_Bλ/A²).

By (3.55) the first right side is at most C/μ and the second at most Cλ, once A is large. And e₂ ≤ Cμ²/K₂² ≤ ½e₁ if K₂ ≥ CK₁. So there is exactly one solution, smooth in time, with |p₁| ≤ C(λ + μ/K₂²)K₁²/λ² ≤ CK₁²/λ, and |p₂| ≤ CK₁²/μ. (D enters p₁ and p₂ through ∫DΠ_Rr⁶dr only. So (3.52) is an ordinary equation in time for D, with one smooth solution.)

*The dent.* D has two parts. The one from p₂: its source is at most CK₁²μ⁻¹R₂⁻⁶ ≤ C(K₁²/K₂³)μ²S on its place, with S = min(r⁻³, (4K₂/μ)²r⁻⁵). Both r⁻³ and r⁻⁵ have ∆₇ ≤ 0, so friction makes S smaller. The source lasts for the time 1/(2μ²). So this part is at most C(K₁²/K₂³)S. The one from p₁: its source is at most CK₁²λ⁻¹R₁⁻⁶ ≤ CK₁r⁻⁵, on K₁ ≤ λr ≤ 2K₁. Compare it with

    Y = (C′/K₁) r⁻³ ( m + q(λr/K₁) ),   q smooth, q′ ≥ 0, q′ ≥ 1 on [1, 2], q = 0 for y ≤ ½, q constant for y ≥ 3.

As λ_t = λ³ and ∆₇(r⁻³q(y)) = r⁻⁵(y²q″ − 6q),

    Y_t − ∆₇Y = (C′/K₁) ( r⁻³λ²yq′ + r⁻⁵(6m + 6q − y²q″) ),   y = λr/K₁.

For m ≥ max y²|q″| the second part isn’t negative. On 1 ≤ y ≤ 2 the first is at least C′K₁r⁻⁵, because λ² ≥ K₁²/r². So for large C′, Y stays above this part of D and above its negative: both start at 0, and Y is infinite at r = 0. So it is at most (C/K₁)r⁻³. For r ≥ 4K₂/μ it has no source, so there it is at most (C/K₁)(4K₂/μ)²r⁻⁵. That is (ii). For large K₁, and then large K₂, D is less than half of what it was allowed to be (for λr ≤ 1 see (3.56)). So it never gets there, and (i) holds all the time.

*Near the middle.* All sources of D up to the time t lie at r ≥ K₁/λ(t). So D, put equal to 0 before the round, is a solution without a source on r < K₁/λ for the whole past, and at most ε(λ/K₁)³ on its edge. So for r ≤ K₁/(2λ)

    |∇ᵏD| ≤ C_k ε (λ/K₁)^{3+k}. (3.56)

(iii) for γ is (3.55) together with |p₁Π_{R₁}| ≤ CK₁r⁻⁵ and |p₂Π_{R₂}| ≤ C(K₁²/K₂)r⁻⁵ on their places. For rh′ it holds for h_Z and N, and for D by the usual local estimates for the heat equation, as its source is smooth at its own size.

(iv) *The form at the middle.* On λr ≤ y₀ and for ℓ ≥ 2, N is λ³(η̄ + (3η̄ + ℓη̄˙)(λr)²/14 − ζ(λr)⁴). For 1 ≤ ℓ ≤ 2, N = 0. So with (3.56) the first eight derivatives of H are at most C. Let u₀, u₂, u₄ be the first numbers of h_Z − D in units of μ. They are close to those of V_s. Then

    P = ℓ⁻³u₀ + η̄,   Q = ℓ⁻⁵u₂ + (3η̄ + ℓη̄˙)/14,   R = ℓ⁻⁷u₄ − ζ.

For ℓ ≤ 3 we have η̄ = 0, and 29Q² − 10PR = ℓ⁻¹⁰(29u₂² − 10u₀u₄) + 10ℓ⁻³u₀ζ ≥ c, by (3.54). For ℓ ≥ 3 we have ζ = 1, and ℓ⁻⁷|u₄| is less than ½ (the part from V is less than 0.001, and the part from D is at most CεK₁⁻⁷, by (3.56)). So R ≤ −½, and −10PR ≥ 5P ≥ c. ∎

**One round after the other.** At the end of the round λ → ∞. By (3.52), h goes to

    Z₁ = h_Z(T₁) + r⁻³χ(μr) − D(T₁)

at every r > 0, and h(t) → Z₁ in the sense of ∫|·|²r⁶dr. The next round has a size 1/μ₁ with μ₁ ≥ κμ, where the fixed number κ is large. *(3.53) holds again.* For r ≤ 4/μ, |Z₁ − r⁻³| ≤ |h_Z| + |D| ≤ Cμ³ + εr⁻³, and that’s at most ε₁r⁻³ for r ≤ r₁/μ, with a small number r₁ that depends on ε₁ only, if ε ≤ ε₁/2. For κ ≥ κ₁/r₁ this reaches to κ₁/μ₁. *The upper limit.* After i rounds of sizes 1/μ₀, …, 1/μ_{i−1}

    Z_i = (Z₀ after friction) + Σ_j ( r⁻³χ(μ_jr) − D_j(T_{j+1}), after friction from T_{j+1} to T_i ).

Each term of the sum is at most 2min(r⁻³, a_j²r⁻⁵) with a_j = 4K₂/μ_j, because friction makes both smaller. And if j < i − 1 it is at most 2μ_{j+1}³ as well, because friction has lasted for at least μ_{j+1}⁻². So

    r³|Z_i| ≤ 1 + 2 + 2Σ_{j<i−1} min( 1, (a_j/r)², (rμ_{j+1})³ ) ≤ 10, (3.57)

if κ ≥ 100K₂. For let j* be the first j with rμ_{j+1} ≥ 1. The terms before it add up to at most 1.1, the next two are at most 1 each, and the others add up to less than 0.1, because a_j/r ≤ 4K₂μ_{j*+1}/μ_j.

*The slope.* In the same way, for every i and every r,

    r⁴|Z_i′| ≤ C_K. (3.57a)

The slope of r⁻³χ(μ_jr) − D_j(T_{j+1}) is at most C_K min(r⁻⁴, a_jr⁻⁵), for D_j by the usual local estimates at the size r, as in (iii). Friction doesn’t make slopes larger: |∇f| after friction is at most what friction makes of |∇f|. It makes r⁻⁴ and r⁻⁵ no larger, as ∆₇r⁻⁴ = −4r⁻⁶ and ∆₇r⁻⁵ = 0. And after the time s it leaves at most Cs⁻² of r⁻⁴. So r⁴|Z_i′| ≤ C_K( 1 + Σ_j min(1, a_j/r, (rμ_{j+1})⁴) ), and the sum is limited as in (3.57). So friction only, for the time s from Z_i, leaves |h′| ≤ C_K min(s⁻², r⁻⁴). With (iii) and (3.56) this gives H₁(a) ≤ C_Kλ while the clock runs, and H₁(a) ≤ C_Ks^{−1/2} with friction only.

**The start.** Take Z₀ = r⁻³χ(r/(2κ₁)) and μ₀ = 1. It meets (3.53). Let the clock start, t = 0, at ℓ = 2 of the first round. There N = 0, and friction only has acted on Z₀ for the time 11/8. Put D = 0 there, and choose the angle as in step 3. So

    v₀ = A z χ(r/(32κ₁)) h_*(r) (e₃ × x) + b(0),   with σ = 1, λ = 2,

where h_* is Z₀ after friction for the time 11/8. This v₀ is smooth, and at rest outside a bounded region. (It isn’t the same all around the line, because of b.) Z₀ is 0 for r ≥ 16κ₁, and the factor χ(r/(32κ₁)) changes h_* for r ≥ 128κ₁ only. There h_* is smaller than e^{−κ₁²}, and the factor makes it smaller still. So Lemma 1 and (3.57) hold from this start as well.

**Stopping.** To get no zero, or no further zero, choose any λ* ≥ 8μ. Let λ go on by (3.47). For a small number τ let ξ go from 1 to 0 while λ goes from λ* to (1 + τ)λ*, and put ξg in place of g in (3.49). After that let σ go from 1 to 0 while λ goes from (1 + τ)λ* to (1 + 2τ)λ*, in the same way as it came in. From then on γ = 0 and b = 0, and there is friction only, for ever. In this time N is replaced by a solution Ñ of Ñ_t = ∆₇Ñ + ξg. Ñ − N has the source −(1 − ξ)g, which at size 1/λ is at most Cλ²w with all derivatives, for a time of at most 2τ/λ*². So |Ñ − N| ≤ Cτw, and on λr ≤ y₀ the same holds for its derivatives. So for one small fixed τ Lemma 1 stays true.

**The order of choice.** The switches, G₀, G₁, χ, Π; then y₀ (and G₂); then ϱ₀ and the ring; then ε₁, κ₀, r₁; then K₁, K₂; then κ₁, κ, τ; then B; then A.

#### Theorem 1d, step 3. The angle

F3 asks for S(v) = ½E′ + H₂ = ∫(−∆v)·(v_t − ∆v)dx. By (a) this is

    S(v) = c₀A² ∫(−∆₇h)γ r⁶ dr + ½H₁(b)′ + H₂(b). (3.58)

By Lemma 1 the right side is at most C_KA²λ³ + CB²λ³(σ² + σ|σ̇|). (For λr ≤ 1, |∆₇h| ≤ Cλ⁵, and for λr ≥ 1, |∆₇h| ≤ C_Kr⁻⁵.) On the left stands (3.45). By (iv), (3.46) and a small ϱ₀,

    |s[H]| ≥ c_s > 0   at every time at which σ > 0. (3.59)

(ϱ₀ is chosen here: so small that the term O(r²) in (3.46) is at most half of the first for r ≤ ϱ₀. By (iv) this needs y₀ only.) So (3.45) and (3.58) are one equation for x. Divide it by λ³A²σB. *While σ = 1:* x s[H] + O(B²/A²) = a number of size at most C_K/B + CB/A². Choose B so large that C_K/B ≤ c_s/8, and then A large. There is exactly one solution, and |x| ≤ ½. *While the ring comes in:* g = 0, so by (3.50) and (3.51) p₁ and p₂ have the factor (B²/A²)(σ² + σσ̇·…) and nothing else. So the whole right side has the factor σ, and |x| ≤ C_B(σ + |σ̇|)/A². That is small, and smooth, also where σ → 0. *While it goes out* it is the same. So ϑ is a smooth function of time, close to π/4 when σ is not 1, and

    |ϑ′| ≤ C_Bλ². (3.60)

(All the amounts here are made of h, g, λ and the switches, and their rates are at most C_Kλ² times their sizes.) **That is F3.** F2 is (3.51).

#### Theorem 1d, step 4. The local laws

Write G = v_t − ∆v = Ag_a + G_b, with G_b = b_t − ∆b. By (3.60) G_b is at most C_Bλ³ on the rings, and its derivatives at size 1/λ as well. Since |v|² and |ω|² are what they are,

    ∂_t|v|² + 2|∇v|² − ∆|v|² = 2v·G,   ∂_t|ω|² + 2|∇ω|² − ∆|ω|² = 2ω·curl G. (3.61)

We need T, F and Q. By the turn in (b) it’s enough to do the upper half of space, if everything is 0 on the plane z = 0. For a function qΘ̄ with q = q(r), Θ̄ = Θ̄(θ), and a smooth Θ₀ ≥ 0 on [π/8, 3π/8] with ∫Θ₀sinθdθ = 1, put I = ∫₀^{π/2}Θ̄sinθdθ and

    F_θ = (rq/sinθ) ∫₀^θ (Θ̄ − IΘ₀) sinθ′dθ′,   F_r = (IΘ₀/r²) ∫₀^r q r′² dr′. (3.62)

Then div(F_re_r + F_θe_θ) = qΘ̄. So we first go around, at fixed r, and then outwards, and only in the middle of the angles. F_r is 0 beyond the push if ∫₀^∞qr²dr = 0.

**Momentum and angular momentum (3.34).** For a symmetric T_a = τ ⊗ e_φ + e_φ ⊗ τ with τ = τ_ρe_ρ + τ_ze_z, the same for all φ, div T_a = ρ⁻¹div(ρτ)e_φ. So we need div(ρτ) = Aρ²zγ = Ar³γ sin²θcosθ. Take (3.62) with q = Ar³γ, Θ̄ = sin²θcosθ. Near the line the integral over θ is O(θ⁴), and near the plane, from the other end, O(cos²θ). So with (iii)

    |ρτ_θ| ≤ CA r⁴|γ| sin³θcos²θ ≤ C_KA ρ³z²w²,   |ρτ_r| ≤ CAΘ₀r⁻²|∫₀^rγr′⁵dr′| ≤ C_KAΘ₀r⁵w².

For the last step: |∫₀^rγr⁵| ≤ C_K∫₀^rr⁶w² ≤ C_Kr⁷w². It is 0 for r ≥ 2K₂/μ by (3.50). So |T_a| ≤ C_KAρ²z²w² ≤ (C_K/A)|Aa|², by (i). For G_b use (e). It is the curl of ∂_t(σBΨ_ϑ(λx)), which has the form asked for there, with rj′ and j in place of j, plus −∆b = −div(∇b + ∇bᵀ). So G_b = div T_b with a symmetric T_b that lives in the two full rings, |T_b| ≤ C_Bλ². There |a| ≥ cλ. So |T_b| ≤ (C_B/A²)|Aa|². Together |T| ≤ (C_B/A)|v|².

**Energy (3.35).** v·G = A²a·g_a + Aa·G_b + b·G_b, since b·g_a = 0. *The part of the swirl:* 2A²r⁴hγ sin²θcos²θ. In (3.62) the θ-part is at most CA²r⁵h|γ|sin³θcos³θ ≤ C_KA²ρ³z³w³. *The part of the rings:* it lives in the full rings and is at most C_BAλ⁴. First go around in φ, to its mean over φ: |F_φ| ≤ C_BAλ³ in the rings. Then in θ, to a multiple of Θ₀: the same size, in the same places. *Outwards:* what is left is q(r)Θ₀(θ), with |q| ≤ C_KA²r⁵w³ + C_BAλ⁴ (the last on λr ≤ ϱ₀ only), and ∫₀^∞qr²dr = 0 by (3.51) and the turn in (b). So for r ≤ 1/λ add up from 0, and for r ≥ 1/λ from ∞, where |q| ≤ C_KA²r⁻⁴:

    |F_r| ≤ Θ₀ C_BA² r⁶w³   for all r,

and 0 for r ≥ 2K₂/μ. (Inside the rings’ distance, r < ϱ₀/(2λ), only the first part of q is there.) On the places of Θ₀, |a| ≥ cr²w. So |F| ≤ C_BA²|a|³ ≤ (C_B/A)|v|³.

**Spin (3.36).** The stretching ω·(ω·∇)v has no term with A³, because swirl alone stretches nothing at any place. The rest of it lives on the rings, and |ω·(ω·∇)v| ≤ C_BA²λ⁶ there. So the left side of (3.36) is

    2A²ω_a·curl g_a + s_b,   where s_b lives on the rings and is at most C_BA²λ⁶.

(Here 2Aω_a·curl G_b, 2Aω_b·curl g_a and 2ω_b·curl G_b are in s_b too.) By (3.39) the first part is

    2A²r²( hγ(3cos²θ − 1)² + (3h + rh′)(3γ + rγ′) sin²θcos²θ ). (3.63)

Let θ₁ be the angle with 3cos²θ₁ = 1, and y = θ − θ₁. By (3.39) and (i), (iii)

    |ω_a|² ≥ c r² ( w²y² + (3h + rh′)² sin²θcos²θ ). (3.64)

ω_a can be 0 where y = 0 and 3h + rh′ = 0, and at r = 0, and nowhere else. *Around:* use (3.62) for 0 < θ < θ₁ and for θ₁ < θ < π/2 by themselves, each with a bump of its own, in the middle of its own part, Θ₁ on [π/8, π/4] and Θ₂ on [π/3, 3π/8]. The integral over θ starts at the line or at the plane, and at θ₁ from the other side. So near θ₁ the first term of (3.63) gives y³, the second |y|. Near the line and the plane the integral gives one factor sinθ or cosθ. So

    |Q_θ| ≤ C_KA² sinθcosθ r³ · rw² ( wy² + |3h + rh′||y| ).

Near the line and near the plane |y| ≥ c, and |3h + rh′| ≤ C_Kw there. Elsewhere sinθcosθ ≥ c, and w|3h + rh′||y| ≤ w²y² + (3h + rh′)². So in both cases, by (3.64), |Q_θ| ≤ C_KA² r²sinθcosθ w|ω_a|² ≤ (C_K/A) A³|a||ω_a|². *From one part to the other:* call X the total of what is left in the part θ < θ₁ of the upper half (bumps and rings). |X| ≤ C_BA²λ³. By F3 the total over the whole upper half is 0, so the other part has −X. In the shell ϱ₀/2 ≤ λr ≤ ϱ₀ let X go through θ = θ₁, from Θ₂ to Θ₁. There |rh′| ≤ h, by (iv) and a small ϱ₀, so 3h + rh′ ≥ 2h, and |ω_a| ≥ cλ² at every θ. So this costs |Q_θ| ≤ C_BA²λ⁵, and the allowed amount is A³|a||ω_a|² ≥ cA³λ⁵. The part s_b on the rings goes first to its mean over φ, then in θ to the bump Θ₁, in the same shell, at the same cost. *Outwards:* now each of the two parts has the total 0. With |q| ≤ C_KA²r³w³ + C_BA²λ⁶ (the last on the shell only), adding up from 0 for r ≤ 1/λ and from ∞ for r ≥ 1/λ gives |Q_r| ≤ C_BA²r⁴w³. On the places of Θ₁ and Θ₂, |a||ω_a|² ≥ cr²w·r²w². So in all |Q| ≤ (C_B/A)·A³|a||ω_a|². And |v| ≥ A|a|, |ω|² ≥ ¼A²|ω_a|²: on the rings because |ω_a| ≥ cλ², |ω_b| ≤ C_Bλ² and A is large, elsewhere because ω_b = 0.

**Helicity (3.36a).** The left side is ω·G + v·curl G = 2ω·G + div(G × v). Both *a* and g_a lie along e_φ, and ω_a has no part along it. So ω_a·g_a = 0 and g_a × a = 0, and every term that is left has b in it and lives on the rings. G × v is at most C_BAλ⁴ there, and 2ω·G at most C_BAλ⁵. By (b) and (c), which holds in each half by itself, the total of 2ω·G over the upper half is 0. So go around in φ, then in θ and outwards, all in the shell ϱ₀/2 ≤ λr ≤ ϱ₀ and π/8 ≤ θ ≤ 3π/8. That costs at most C_BAλ⁴. The allowed amount there is |v|²|ω| ≥ cA³λ⁴.

So for A ≥ C_B/δ all four hold with the factor δ. When there is friction only, G = 0 and b = 0, and the right sides are 0. ∎ (local laws)

#### Theorem 1d, step 5. The ladder

For a motion with v_t = ∆v + G, multiply by (−∆)ⁿv and add up: ½H_n′ = −H_{n+1} + ∫∇ⁿ⁻¹G·∇ⁿ⁺¹v up to the sign, so

    H_n′ + H_{n+1} ≤ H_{n−1}(G)   for every n ≥ 1. (3.65)

So F4 follows from H_{n−1}(G) ≤ c_nE²H_n. By Hardy’s inequality E ≥ A²H₁(a) = c₀A²∫h′²r⁶dr ≥ cA²∫h²r⁴dr ≥ cA²λ. So it is enough that, for all n ≥ 1,

    H_{n−1}(G) ≤ c A⁴ c_n λ² H_n(v),   H_n(v) = A²H_n(a) + σ²B²λ^{2n−1}h_n. (3.66)

*The ring is rougher than the swirl.* g is built from functions with n-th derivatives up to C^{n+1}(n!)^{3/2}, at size 1/λ and, in the tail, at size r ≥ 1/λ. So

    H_{n−1}(g_a) ≤ C_K^{n+1}(n!)³ λ^{2n+1},   and   h_n ≥ cⁿ⁺¹(n!)⁴. (3.67)

For the second look at M along a ray from 0, in a direction (θ, φ) with Θη ≠ 0. Let f(s) be its part along e_θ at r = ϱ₀/2 + s, which is −r⁻¹(rj)′Θη. All its derivatives at s = 0 are 0, and |f(s)| ≥ c₁e^{−1/s} for 0 < s ≤ s₁, with s₁ ≤ 1. By Taylor’s formula f(s) = ∫₀^s(s − s′)ⁿ⁻¹f⁽ⁿ⁾(s′)ds′/(n−1)!, so

    c₁e^{−1/s} ≤ |f(s)| ≤ s^{n−½}/(n−1)! · ( ∫₀^s|f⁽ⁿ⁾|² )^{1/2}.

Take s = s₁/n. Then ∫|f⁽ⁿ⁾|² ≥ cⁿ⁺¹((n−1)!)²n^{2n} ≥ cⁿ⁺¹(n!)⁴, with a new c. |∇ⁿM| is at least the n-th derivative along the ray. Add up over the directions.

*While σ = 1.* A²H_{n−1}(g_a) ≤ C_K^{n+1}(n!)³A²λ^{2n+1} is at most a number (not depending on n) times A²λ²·λ^{2n−1}h_n, since Cⁿ/n! is limited. And H_{n−1}(G_b) is made of H_{n+1}(b), which by the proof of (3.8) is at most C(n+1)⁸λ²H_n(b), and of the rates of λ and ϑ, which give at most C_B(n+1)²λ²H_n(b). (x·∇ raises the order by one, and the ring keeps it in place. H_{n−1}(M) ≤ CH_n(M), because the ratios H_{n+1}/H_n only go up.) By (3.1) all this is at most C_BM₀c_n(A² + 1)λ²H_n(v) for every n. So one large A gives (3.66).

*While the ring comes in or goes out.* Now γ consists of the transfer only, with the factor C_B(σ² + σ|σ̇|)/A². So A²H_{n−1}(g_a) ≤ C_B^{n+1}(n!)³σ²A⁻²λ^{2n+1}, and that is at most C_BA⁻²λ²H_n(b). In G_b there is one new term, σ˙λ²·(ring), with H_{n−1} at most Cσ̇²B²λ^{2n+1}h_n. By Hardy’s and Rellich’s inequalities H₂(a) ≥ c∫h²r²dr ≥ cλ³, and H₁(a) ≤ C_Kλ by (3.57a), so H_n(a) ≥ H₁(H₂/H₁)^{n−1} ≥ cⁿλ^{2n−1}. So we need

    σ̇²h_n ≤ C A⁴ c_n ( cⁿ + σ²h_n )   for 0 < σ ≤ 1. (3.68)

Near its flat end σ = e^{−1/s}, so |σ̇| = σ(ln(1/σ))². If σ²h_n ≥ cⁿ, then ln(1/σ) ≤ ½ln(h_n/cⁿ) ≤ Cn ln(n+1), and σ̇² ≤ Cσ²(n ln(n+1))⁴ ≤ Cσ²(n+1)⁸. If σ²h_n < cⁿ, then σ̇²h_n = σ²(ln(1/σ))⁴h_n is largest at σ²h_n = cⁿ (or σ isn’t small, and it’s limited by C(n+1)⁸cⁿ all the same), so it is at most C(n+1)⁸cⁿ. By (3.1) one large A gives (3.68) for all n. ∎ (ladder)

#### Theorem 1d, step 6. The rest

**F1.** Between zeros everything is smooth. Near a zero h(t) → Z₁ as above and ∫|b|² = σ²B²h₀/λ → 0. **F2.** K has no jump, K′ = −2E off Z, Z is a list, and the total of E ≤ CA²λ over a round is limited. **F5** follows from F4 as in Step 9 of Theorem 1. **F6.** E ≥ cA²λ, and ∫|v|³ ≥ cA³∫h³r⁸dr ≥ cA³ times the logarithm of κ₁λ/μ. In the time of friction only after a zero the same holds with (t − T₀)^{−1/2} in place of λ: there h is at least cr⁻³ for (t − T₀)^{1/2} ≤ r ≤ κ₁/(2μ). At a zero h = Z ≥ ½r⁻³ near 0, and both totals are infinite. **F7** is (c) and (d). Friction only keeps it.

**The histories.** All start with the first round from Z₀. For exactly n zeros do n rounds, with μ_{i+1} = κμ_i. Then friction only, for ever. For none stop in the first round, at any λ*, as large as you like. For infinitely many never stop. Round i lasts for the time 3/(2μ_i²), so the zeros pile up at one time T_∞. There h → Z_∞ in the same sense, and Z_∞ ≥ cr⁻³ near 0: take r between r₁/μ_i and r₁/μ_{i−1}. At the start of round i Z_i ≥ ½r⁻³ around there, the friction of all later rounds lasts for at most 2/μ_i², so it leaves at least c(r₁)r⁻³, the dents take at most Cεr⁻³, and N ≥ 0 there in all later rounds, as λr > 2y₀. (So ε is chosen after r₁.) So T_∞ is a zero as well. E and ∫|v|³ go to infinity as t → T_∞, because v(t) → v(T_∞) in the sense of ∫|·|², and then neither of them can have a lower limit below its value at T_∞, which is infinite. After T_∞ there is friction only. *A* is chosen once for all of them, and the start is the same. ∎

**The gaps can be as short as you like.** Any sizes with μ_{i+1} ≥ κμ_i will do, with the same start and the same A. And at the distance d from the nearest zero E ≤ C_BA²d^{−1/2}. While the clock runs, that is E ≤ C_BA²λ and (3.47). With friction only since a zero at T₀ it is E ≤ C_KA²(t − T₀)^{−1/2}, by (3.57a). Theorem 3 (b) in section 5 needs no more than that.

**What is new against Theorem 1b.** Theorem 1d contains it: the start is of the same kind, the laws are stronger, and the condition on the numbers c_n is the weaker one, (3.1). It doesn’t contain Theorem 1c. Energy can cross a place at rest by friction only, not by F, as |F| ≤ |v|³. That’s what went wrong in Theorem 1b. Here the motion, after its start, isn’t at rest in any whole region: h > 0 wherever r ≤ 4K₂ (as for Z_∞), and for r > 2K₂ h solves the heat equation without a source, so it is analytic there and can’t be 0 in a whole region.

**What these histories still break.** They aren’t flows. The equation says more than how much may move: it says that the flow itself brings it. In a flow T, F and Q of (3.34) to (3.36) are −v ⊗ v − p, −(|v|² + 2p)v and −|ω|²v. In our histories energy and spin move across the swirl. They don’t ride with it. Two simple laws show that:

- *Around a closed curve without spin, only friction changes how fast the fluid goes round.* For a flow u_t − ν∆u = u × ω − ∇(p + ½|u|²). So for every φ as in (3.31)

    | d/dt ∫u·φ dx − ν∫u·∆φ dx | ≤ ∫ |u||ω||φ| dx. (3.69)

 This is the law of Kelvin and Helmholtz, with friction. Our histories break it, with any factor on the right. (Take for φ a swirl close to the circle below.) ω is 0 on the circle θ = θ₁, r = r*, where f = r³h is largest. (That is outside the rings, where f is at most Cϱ₀³.) Since f_t = f″ − 6f/r² + r³γ, the largest value of f can only fall as long as there’s no push at r*. But it’s at most 1 at the start, and at the end of the first round f is nearly 1.5 at r = 4/μ. So at some time there’s a push on that circle.

- *The fastest spin grows only by being stretched.* At a place where |ω| is largest, moving along changes nothing, and friction can only lower it. So in a flow the largest |ω|² grows at most at the rate 2ω·(ω·∇)u, read at that place. In our histories the largest |ω| goes with Aλ² and passes every number towards a zero. For small ϱ₀ it’s reached outside the rings, and there nothing is stretched.

A larger A repairs neither of them. We don’t know whether other motions could keep these two as well. The other things are: two of our histories agree for a while and then part; they aren’t analytic in space and time; and the exact balances (2.5) for n ≥ 2 don’t hold.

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

# PAGE 13.5d

On the site: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-speed-and-size.html

Navier–Stokes · Proofs

## A Top Speed and a Smallest Size

The Navier–Stokes equation has no top speed in it and no smallest size. Nature has a top speed, the speed of light, and it has a grain, Planck’s constant. Every flow of this equation that stays smooth and isn’t at rest has a top speed and a smallest size, always both, and one that keeps to either can’t break down. The equation has no number for either, and ten laws that every flow obeys can’t tell you if a fluid breaks down.

### 1. Two things the equation doesn’t know

This is the original equation, in three directions, for a fluid that’s left alone. u is the velocity, p is the pressure, and ν > 0 is the friction:

    ∂_t u + (u·∇)u + ∇p = ν∆u,   div u = 0 (1)

Two amounts matter. K is the squared speed, added up over space. It’s twice the energy. E is the squared spin, added up:

    K = ∫|u|² dx,    E = ∫|curl u|² dx = ∫|∇u|² dx

A fluid breaks down when E passes every number. We call a time like that a **zero**, because 1/E² reaches 0 there. And √(K/E) is a length. We call it the **typical size** of the flow: it’s large when the motion sits in large whirls, and small when it sits in small ones.

The equation has one constant in it, the friction ν. Nothing in it says how fast a fluid may go, and nothing in it says how fine its motion may get. Two of the most basic observations in physics speak to that:

| | The observation | It leads to | What we add to the equation |
|---|---|---|---|
| **A top speed** | Nothing moves faster than light. C is the speed of light. | Relativity | \|u\| ≤ C at every place and every time (2) |
| **A grain** | Nature is granular. Action comes in whole grains of Planck’s constant ħ. | Quantum physics | The typical size never falls below a smallest size ℓ > 0: √(K/E) ≥ ℓ at every time (3) |

Here’s what we can prove:

- **Add the top speed, and a fluid that keeps to it can’t break down.** Spin costs energy: section 2.
- **Add the smallest size, and a fluid that keeps to it can’t break down.** The energy balance does it alone: section 4.
- **A flow that isn’t at rest stays smooth for all time if and only if it has a top speed of its own, and if and only if it has a smallest size of its own.** So a breakdown needs both gone at once: speeds past every limit, and sizes below every size you name. And each of the two is the same thing as the missing fact of Ten Laws Can’t Settle Navier–Stokes. Here’s What’s Missing (page 13.5 in this file). Section 5.
- **From ten laws the question is undecidable without the two, and decided with either one.** Ten laws that every flow obeys allow no breakdown, one, or infinitely many, from one and the same start. Add a top speed or a smallest size, and there’s none. Given the ten laws, that’s exactly the information that’s missing: Theorem 4.
- **The equation without the energy balance doesn’t decide it either.** In a box with joined faces, read through averages and with nothing asked about the energy, it allows both answers from one and the same start. Add a top speed or a smallest size, and at most one motion is left from each start, and it’s smooth: Theorem 6. The first half is a theorem of Buckmaster, Colombo and Vicol. Ask for the energy balance as well, and you have the prize problem. There each start has only one answer. Nobody knows it for every start, and we haven’t shown that it can’t be found.
- **The equation has no number for either one that holds for all its flows.** It has no speed and no size of its own: section 6. Whether each flow keeps a top speed of its own is the prize problem, and that’s still open: section 8.

That a fluid with a limited speed can’t break down has been known since Leray, 1934. What’s here is a short proof that shows what the spin costs and gives every limit as a number, the same for a smallest size, and what the two say about the equation.

**Where the two come from in our physics.** The top speed comes with the premise [All particles move at the speed of light](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/housekeeping/premises.html#GEOMETRY.SPEED): “This also explains why there is a maximum speed.” For the grain, the premise [The smallest distance](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/housekeeping/premises.html#GRANULARITY.MINIMUM_DISTANCE) says: “Granularity enforces a minimum distance in M₃, and M₁ is no different.” (M₃ is space and M₁ is time.) Planck’s constant alone isn’t a length: its unit is an energy times a time. How large the smallest distance is isn’t derived yet, and the theorems here don’t need to know: any ℓ above 0 will do. One step is missing. We haven’t derived that the velocity of a fluid takes over the smallest distance of the waves it’s made of. So on this page (3) is a premise, just as (2) is.

### 2. The law with a top speed

**The law.** As long as a smooth flow keeps to (2),

    **E + (C²/4ν²) K   never goes up.** (4)

The units match. K is a speed² times a length³, E is a speed² times a length, and C²/ν² is one over a length². The fluid fills all of space, and no inequality for a box goes into the proof.

So spin has a price, and the price is energy. Each unit of E that a flow adds costs it at least 4ν²/C² of K. The fluid is left alone, so nobody puts any energy back in. So all the spin that it can ever add is limited.

**Theorem 1.** Take a flow of (1) that starts smooth and fades fast at large distance. Suppose it keeps to (2) for as long as it’s smooth. Starting below C isn’t enough (section 8). Then it has no zero, and it stays smooth for all time. At every time t

    E(t) ≤ E(0) + (C²/4ν²) K(0), (5)

    ∫₀^∞ E² dt ≤ ( E(0) + (C²/4ν²) K(0) ) · K(0)/(2ν). (6)

And if you don’t know the spin at the start, the energy is enough from any later moment δ > 0 on:

    ∫_δ^∞ E² dt ≤ (K(0)²/4ν²) · ( 1/δ + C²/(2ν) ). (7)

A limit on the total of E² over time is the missing fact of Ten Laws Can’t Settle Navier–Stokes. Here’s What’s Missing (page 13.5 in this file). With a top speed we have it, with a number.

### 3. Its proof

Everything here happens while the flow is smooth, so before a first zero if there is one. A dash means the rate of change in time.

**Step 1. Energy is only lost to friction.** Multiply (1) by 2u and add up over space. The terms with (u·∇)u and ∇p add up to 0, because div u = 0. What’s left is

    K′ = −2νE,   so   ∫₀^t E ds ≤ K(0)/(2ν). (8)

**Step 2. How the spin changes.** Multiply (1) by −2∆u and add up. The pressure drops out again. With H₂ = ∫|∆u|² dx

    E′ = −2νH₂ + 2∫(u·∇)u·∆u dx. (9)

The first term is friction. The last one is the stretching. It’s the only thing that can make the spin grow, and it’s what makes this problem hard.

**Step 3. The top speed holds the stretching.** This is the only place where C comes in. The first u in the last term is at most C. So by the Cauchy–Schwarz inequality

    |∫(u·∇)u·∆u dx| ≤ C √(E H₂). (10)

**Step 4. Friction against stretching.** A square is never below 0. Take (2ν√H₂ − C√E)² ≥ 0, multiply it out and divide by 2ν:

    2C √(E H₂) ≤ 2νH₂ + (C²/2ν) E. (11)

Put (10) and (11) into (9). The friction uses up all of H₂, and E′ ≤ (C²/2ν) E.

**Step 5. Bring in the energy.** By (8), (C²/4ν²) K′ = −(C²/2ν) E. Add that to step 4. The right sides cancel:

    ( E + (C²/4ν²) K )′ ≤ 0.

That’s the law (4).

**Step 6. The limits.** K is never below 0, so (4) gives (5). Call the right side of (5) M. Then E² ≤ ME, and with (8) the total of E² is at most MK(0)/(2ν). For (7), look at the time from 0 to δ. By (8) the total of E over it is at most K(0)/(2ν), so at some moment s in it E(s) ≤ K(0)/(2νδ). From s on, (4) gives E ≤ K(0)/(2νδ) + (C²/4ν²) K(0), because K(s) ≤ K(0). Multiply by K(0)/(2ν) once more.

**Step 7. No zero, ever.** At a zero E would pass every number. By (5) it never passes M, and M doesn’t depend on the time. So there is no first zero. A smooth flow goes on being smooth for as long as E stays limited (Leray, 1934). So it’s smooth for all time. None of the limits depends on the time, so (6) and (7) hold up to ∞. Every finer level of detail stays limited too, by (5.2) of How Many Zeros? The Proofs (page 13.5a in this file). ∎

### 4. The law with a smallest size

Now forget the top speed, and add the grain instead: the typical size of the flow never falls below ℓ. In letters, (3) says ℓ²E ≤ K.

**Theorem 2.** Take a flow of (1) that starts smooth and fades fast at large distance. Suppose it keeps to (3) for as long as it’s smooth. Then it has no zero, and it stays smooth for all time. At every time t

    E(t) ≤ K(0)/ℓ², (12)

    ∫₀^∞ E² dt ≤ K(0)²/(4νℓ²). (13)

**Proof.** By (8) K never goes up. So E ≤ K/ℓ² ≤ K(0)/ℓ², and that’s (12). For (13) use (8) once more:

    E² ≤ KE/ℓ² = −KK′/(2νℓ²) = ( −K²/(4νℓ²) )′.

Add up over time. E never passes K(0)/ℓ², so there’s no first zero, and the rest is step 7. ∎

**This one needs nothing but the energy balance.** It takes no top speed and no law for the spin, and it holds from the first instant. A fluid that can’t make whirls finer than ℓ can’t hold more spin than its energy allows at that size.

And (3) asks for little. If no wave in the motion is shorter than 2πℓ, then (3) holds. It doesn’t ask for that much: √(K/E) is an average, so a flow that keeps to (3) may still hold a little of something finer.

### 5. You can’t have one without the other

**Friction turns a top speed into a size.** Put ℓ_C = 2ν/C. That’s a length, and the law (4) reads

    E + K/ℓ_C²   never goes up.

So the top speed enters the law only as a size.

**The size law.** As long as a smooth flow that isn’t at rest keeps to (2), its typical size shrinks no faster than this:

    √(K/E) at the time t  ≥  √(K/E) at the start · exp( −C²t/(4ν) ). (14)

The right side is above 0 at every finite time. So a fluid with a top speed has a smallest size up to every finite time. Theorem 3 below does better: it has one for all time.

**Proof.** The term (u·∇)u adds up to 0 against u itself, because div u = 0. So in the stretching of (9) we may write ∆u + (E/K)u in place of ∆u. The square of that, added up, is H₂ − E²/K. Call it W. So the stretching is at most C√(EW) in size. From (8) and (9)

    (E/K)′ = ( −2νW + 2∫(u·∇)u·∆u dx ) / K ≤ (C²/2ν) · E/K,

by the square of step 4, with W in place of H₂. So E/K grows at most like exp(C²t/(2ν)). Take the root and turn it over. All this holds up to the first moment at which K reaches 0, if there is one. Up to there E/K stays below a fixed number, and by (8) K′ = −2ν(E/K)K, so K can’t fall faster than an exponential, and that moment never comes. E stays above 0 as well: a motion with E = 0 is the same everywhere, and one that fades is then at rest. ∎

The proof takes the top speed only as the largest speed of each moment. So write V(t) for the largest speed in the fluid at the time t. Then for every smooth flow that isn’t at rest, with no premise at all,

    √(K/E) at the time t  ≥  √(K/E) at the start · exp( −(1/4ν) ∫₀^t V² ds ). (15)

A flow can only get finer as fast as its speed lets it.

**Theorem 3 (if and only if).** Take a flow of (1) that starts smooth, fades fast at large distance, and isn’t at rest. These four say the same thing:

- **(a)** It has no zero: it’s smooth for all time.
- **(b)** It has a top speed of its own: one number that its speed never passes, at any place, for as long as it’s smooth.
- **(c)** It has a smallest size of its own: one length above 0 that its typical size never falls below, for as long as it’s smooth.
- **(d)** The total of E² over the time that it’s smooth is finite.

The top speed in (b) needn’t be the speed of light. A smooth flow may pass C (section 8).

**Proof.** The numbers c₁ and (5.2), and the laws with a number, are those of How Many Zeros? The Proofs (page 13.5a in this file).

*From (b) to (a), from (c) to (a), from (d) to (a).* The first is Theorem 1, with that number in place of C. The second is Theorem 2. The third is Theorem 2 of that page: before a zero the total of E² passes every number.

*From (a) to (d).* By (8) the total of E over all time is at most K(0)/(2ν). So at some moment s the product K(0)E(s) is below ν⁴/c₁. From there on E can only fall (“Small starts”, section 2 of that page). Up to s the flow is smooth, so E is limited there too. So E never passes one number E*, and by (8) the total of E² is at most E*K(0)/(2ν).

*From (d) to (b).* By (5.2) H₂ stays limited for all time, and so does E. In three directions V² ≤ c√(EH₂) with one fixed number c (appendix). So the speed stays limited for all time.

*From (d) to (c).* Law 4 says E′ ≤ −νH₂ + (c₁/ν³)E³. Add it up over time: ν times the total of H₂ is at most E(0) plus (c₁/ν³) times the largest value of E times the total of E². So the total of H₂ is finite. Then so is the total of V², because the total of √(EH₂) is at most the root of the total of E times the root of the total of H₂. By (15) the typical size stays above one fixed length for all time. ∎

The two numbers belong to the flow. No one number serves all flows (section 6). And the same holds up to a finite time T, for a flow that’s smooth before T: T isn’t a zero if and only if its speed before T stays below some number, and if and only if its typical size before T stays above some length. There (a) gives (d) at once: if T isn’t a zero, E is limited before T, and so is the total of E² over a finite time.

**So the missing fact, a top speed and a smallest size are three names for one thing.** (d) is the missing fact of Ten Laws Can’t Settle Navier–Stokes. Here’s What’s Missing (page 13.5 in this file). A flow that has one of the three has all of them, and a flow that lacks one lacks all of them.

**And a breakdown needs both gone at once: speeds past every top speed, and sizes below every smallest size.** Forbid either one, and it can’t happen.

### 6. The equation has no number for them

The equation has one constant, ν. Its unit is a length squared divided by a time. From that alone you can’t make a speed, and you can’t make a length. So the equation has no top speed and no smallest size of its own.

You can see it in its solutions. Take any flow and look at it λ times finer: λ times the speed, 1/λ of the size, 1/λ² of the time. That’s a flow again, for every λ. Whatever speed one flow has, another has more. Whatever size one has, another is finer. So no one top speed and no one smallest size holds for all flows.

Add C, and ν/C is a length and ν/C² is a time. Add ℓ, and ν/ℓ is a speed and ℓ²/ν is a time. Either one gives the equation a ruler and a clock. Then the zoom isn’t free any more: zoomed far enough, every flow that isn’t at rest breaks (2), and it breaks (3) as well.

**That’s the missing information.** We have ten laws that every flow obeys, and we proved that they can’t tell you how many zeros there are. None of the ten has a fixed speed or a fixed size in it. Either addition changes the answer at once:

| What you know | How many zeros can there be? |
|---|---|
| The ten laws | None, any number, or infinitely many |
| The ten laws, and nothing moves faster than C | **None** |
| The ten laws, and the typical size never falls below ℓ | **None** |

The ten hold for every flow. (2) and (3) are premises that we added.

**Theorem 4 (undecidable without them, decided with either one).** Take the motions that obey the ten laws and aren’t at rest. The flows of (1) are among them, and so are the motions that we built.

- **(a)** From the ten laws alone you can’t prove that there’s no zero, and you can’t prove that there is one. From one and the same start they allow a motion with no zero and a motion with one. (For a slow enough start they do prove it: there’s no zero.)
- **(b)** For every such motion these say the same thing: it has no zero; it has a top speed of its own; it has a smallest size of its own; its total of E² is finite. The last three are read for as long as it’s smooth from the start.
- **(c)** So neither a top speed nor a smallest size follows from the ten laws. Add (2) or (3) to them, and the question is decided: there’s no zero. And they can be added without a contradiction.

**Proof.** (a) is Theorem 1b of How Many Zeros? The Proofs (page 13.5a in this file). For (b), go through the proof of Theorem 3 again. It uses the energy balance (8), the exact law for the spin (9), law 4, and inequalities that hold for every smooth motion with div u = 0 whose slopes of every order have finite totals. It uses the equation for one more thing only: that a flow stays smooth for as long as E stays limited. For a motion that obeys the laws, law 1 already says that it’s smooth at every time that isn’t a zero, so that step isn’t needed. (c) follows: if a top speed came with the ten laws, then by (b) they would rule out every zero, and by (a) they don’t. The same goes for a smallest size. That (2) or (3) decides it is Theorems 1 and 2, whose proofs use the same laws. And there’s no contradiction: by (b) the motion without a zero in (a) has a top speed and a smallest size of its own. Zoom out far enough, and it keeps to (2) and to (3). The zoom keeps all ten laws, and from the zoomed start there’s still a motion with a zero as well. ∎

All of this stays true if you hold laws 8 to 10 to every single place. Then (a) is Theorem 1d of that page. (b) and (c) don’t use those three laws, and the zoom keeps the stronger forms too.

**What “undecidable” means here.** Take the ten laws and that one start as axioms about one motion. They don’t prove “it has no zero”, and they don’t refute it, because both motions exist. A logician would say that “it has no zero” is independent of them, the way the parallel postulate is independent of Euclid’s other axioms. A top speed or a smallest size is an axiom that decides it. The word says nothing here about what a computer can find out, and it doesn’t say that the prize problem can’t be settled.

**And no proof that every fluid stays smooth comes without the two.** Whoever proves that every flow of (1) stays smooth has proved that every flow that isn’t at rest has a top speed and a smallest size of its own. That’s Theorem 3. And whatever you add to the ten laws, if it keeps every motion smooth, it gives each of them both. That’s (b).

**The amounts from the conservation laws, read at the start, don’t hold the missing information.** This one is about true flows:

**Theorem 5.** Fix ν, a time T > 0 and an energy above 0. For every number N there’s a smooth start with that energy, and with momentum, angular momentum and helicity all 0, whose flow of (1) has a total of E² above N up to the time T. So no formula made from ν, T, the energy, the momentum, the angular momentum and the helicity at the start limits that total for all flows. The proof is in the appendix.

If the formula may use E(0) as well, nobody knows. In a box with joined faces such a limit exists if and only if every flow stays smooth (Tao, 2007).

With (2) the proof of Theorem 1 needs only two of the ten: the energy balance (8) and the exact law for the spin (9). It doesn’t need the equation again. For every smooth motion with div u = 0 that fades fast enough, the stretching in law 3 is the last term of (9), so (10) holds for it too. With (3) the proof of Theorem 2 needs only one of the ten, the energy balance. So either premise rules out every motion with a zero that we built for the laws. All of them pass the speed of light on the way, and all of them shrink below every size.

There’s a shorter way to see that a top speed leaves no zero, but it hides more. By law 6 the total of |u|³ over space passes every number at a zero. With a top speed it’s at most CK(0). That rests on a deep theorem (Escauriaza, Seregin and Šverák, 2003), and it gives you no number for E. The proof in section 3 takes a few lines and gives you one.

#### Is it undecidable from the equation itself?

That depends on what you ask for. At a breakdown the slopes in (1) no longer make sense. So mathematicians read the equation through averages: it has to hold for every smooth φ with div φ = 0 that you average u with (appendix). A motion like that is called a weak solution.

**Theorem 6.** Take a box with joined faces, and motions with no drift: the velocity averages to 0 over the box. Ask for only two things: the equation, read through averages, and that neither the motion nor its energy jumps.

- **(a)** From every smooth start there’s a motion like that which doesn’t stay smooth (Buckmaster, Colombo and Vicol, 2022). From a slow enough start there’s also one that stays smooth for all time. So from one and the same start the equation, read this way, allows both.
- **(b)** Add (2), or add (3). Then from every smooth start there’s at most one motion left, and it’s smooth for all time. And it keeps the energy balance, though nobody asked it to. (In a box with the side s, take ℓ no larger than s/2π. Above that only rest is left.)

The proof is in the appendix. So the equation without the energy balance doesn’t decide it, and with a top speed or a smallest size it does.

**But that isn’t the prize problem.** The motion in (a) that doesn’t stay smooth ends up with more energy than it started with. It breaks law 2, and no fluid that’s left alone does that. And it doesn’t break down the way a flow would have to. It leaves the smooth flow at a moment when that flow is still smooth, and only right after that does its E pass every number. So ask for the energy balance as well. Then the equation and a smooth start fix the flow up to its first zero (Leray, 1934). So wherever (a) allows both, the energy balance alone already picks the smooth one. What’s missing in (a) can be a top speed, a smallest size, or the energy balance. For the prize problem you have the energy balance from the outset. A motion with a zero and a motion without one, from the same start, can’t both be allowed. So no proof with two motions can work there. For each start the answer is already there, yes or no, and nobody knows it for every start. So in the sense of the table below this question isn’t undecidable. Whether a proof can settle it is another matter. We haven’t shown that it can’t.

| What you ask for | Does the fluid stay smooth? | And with a top speed or a smallest size added |
|---|---|---|
| The ten laws | **Undecidable:** one start allows both answers | **Yes** (Theorem 4) |
| The equation without the energy balance, in a box, read through averages | **Undecidable:** one start allows both answers | **Yes** (Theorem 6) |
| The equation and the energy balance | **Open.** That’s the prize problem | **Yes** (Theorems 1 and 2) |

“Undecidable” means the same in both rows: what you ask for allows both answers from one and the same start. In the last column the answer is about the motions that keep to the limit.

**Could it be that nobody can ever settle it?** For one start something is known. Take a box with joined faces, no drift, and a start and a friction that a computer can work out to any accuracy, with a sure limit on the error. A finite sum of waves with fractions in it is such a start. If its flow stays smooth for all time, then a finite calculation can prove that. It follows the flow, with a test that shows how near the true flow is, until the flow is slow enough (Chernyshenko, Constantin, Robinson and Titi, 2007). From there on “Small starts” of How Many Zeros? The Proofs (page 13.5a in this file) does the rest. So if no proof could ever settle the question for one such start, its flow would break down. And whoever shows that it can’t be settled has settled it. About all starts at once this says nothing.

**And what comes after a breakdown?** There the equation may lose its hold even with the energy balance. From a start that’s smooth except at one point, it allows infinitely many futures. They differ right from the start, and for some time all of them are smooth and keep their energy balance exactly, place by place ([Hou, Qin, Song and Zhang, November 2026](https://arxiv.org/abs/2611.06117); for the energy inequality [Hou, Wang and Yang, 2025](https://arxiv.org/abs/2509.25116), with a computer’s help). These are preprints. We’ve read the statements and not the proofs. Nobody knows if a flow that starts smooth can ever get into a state like that. A flow that keeps to (2) or to (3) can’t: in such a start the speed has no limit, and E isn’t finite. And two motions that begin together and both keep to (2), or both to (3), are one and the same (appendix). **So with a top speed or a smallest size, one start has at most one future.**

### 7. What our own fluid has

The laws on this page are about the original equation, and there are no particles in them. Our own fluid (page 13.5b in this file) is another matter. It’s made of particles, it has an equation of its own, and both observations go into it:

- **A top speed.** Each particle has an energy e and a momentum p with e² = E₀² + C²|p|². So its velocity C²p/e never reaches C, and the average over the particles can’t either.
- **A grain of energy.** Every particle has the same rest energy E₀, one fixed number above 0. In our physics that’s the energy of a wave inside the particle, made from Planck’s constant and the frequencies that the Geometry allows there. It isn’t a smallest size: the theorem there takes every smooth start below C, however fine.

| | The original equation | The original equation with (2) or (3) | Our own fluid |
|---|---|---|---|
| **Top speed** | None | (2) is added, or (3) gives each flow one of its own | Built in: no particle reaches C |
| **Smallest size** | None | (3) is added, or (2) gives each flow one of its own | None built in. A start may be as fine as you like |
| **Planck’s constant** | Not in it | Not in it | In the rest energy E₀ > 0 of every particle |
| **Particles** | No | No | Yes |
| **Does it stay smooth?** | The ten laws can’t tell. Open. | Yes, every flow that keeps to the premise | Its particles, as a population, stay smooth for all time, from every start the theorem covers. In the box, with fluid everywhere and a start in local equilibrium, the velocity does too. |

**What we haven’t shown.** We haven’t shown that the proof for our own fluid fails without the top speed or without the rest energy. That proof uses that E₀ is a fixed number above 0 and that the energies have the form above. It doesn’t use the laws (4) or (12) of this page. What keeps that fluid smooth is the way its particles move and meet. And we haven’t shown that our own fluid has a smallest size.

### 8. What it means for Navier–Stokes

**Every zero lies beyond the speed of light and below every size.** If a flow of the original equation ever breaks down, it has to pass C first, and its typical size has to fall below every ℓ. Until it passes C, (4) and (5) hold, and (6) and (7) with the totals taken up to that moment.

**If nothing moves faster than light, or if no fluid gets finer than some smallest size, the equation stops describing a real fluid before it can break down.** What breaks down then is the equation. It no longer tells you what the fluid does. What a fluid made of whole grains does then (page 13.5e in this file) is on a page of its own.

**Is a solution impossible without them?** A smooth one is. Every flow that stays smooth and isn’t at rest has a top speed and a smallest size, always both. If either one is missing, the flow breaks down, and the other one is missing too. That’s Theorem 3. A proof from the ten laws is impossible as well: from one and the same start they allow no breakdown, one, or infinitely many. That’s Theorem 4. What nobody knows is whether the equation itself gives every flow the two. It has no number for them that holds for all its flows. If the equation does give every flow the two, somebody may find the proof. If it doesn’t, some flow breaks down, and that flow has neither. Then the equation has to be told more. Adding (2) or (3) rules every such flow out. It doesn’t mend it: from its start no flow of (1) keeps to either. And whatever you add to it, every flow that’s left, isn’t at rest and stays smooth has both.

**Add one, and you get the other.** You may add both, and one is enough. A flow that keeps to a top speed has a smallest size of its own, and a flow that keeps to a smallest size has a top speed of its own.

**It doesn’t settle the prize problem.** That problem is about the equation as it stands, and the equation has no top speed. A start below C isn’t enough: some flows of (1) start slower than light and pass it. For those, (1) and (2) can’t both be right, and Theorem 1 says nothing. Passing C isn’t a breakdown. To break down, a flow has to pass every speed in a finite time, and nobody knows if one can. The same goes for (3): some flows start coarser than ℓ and get finer.

**We added a top speed or a smallest size, and nothing else.** We kept the original equation, where pressure acts at once over any distance, and added one premise to it. Nothing more of relativity or of quantum physics goes in. Planck’s constant itself isn’t in the theorems: (3) only asks for some ℓ above 0. The proofs would work with any fixed top speed and any fixed smallest size. We use the speed of light because that’s the top speed nature has.

**The limits are finite, and they’re huge.** For the water in a glass C²/4ν² is about 2 × 10²⁸ per square metre, and the size 2ν/C is about 7 × 10⁻¹⁵ metres, far smaller than an atom. In (14) C²/(4ν) is about 2 × 10²² per second, so after one second the factor is exp(−2 × 10²²): above 0, and far too small to write out. So the laws rule out infinity. They don’t say that the water is calm. And real water leaves this equation much earlier: long before the speed of light it starts to compress.

### Appendix: for AI reviewers

This part is only for AI reviewers.

**In Lean.** (4), (5), (6) and (7), from the two balances (8) and (9) and the inequality (10), with a total up to any finite time in place of ∞: [`the_missing_law` and `from_any_moment_on`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/TheMissingLaw.lean). (13) from the energy balance and (3); (15) and the size law (14), said for E/K, from the two balances and the inequality for the stretching in the proof: [`a_smallest_size`, `the_size_law_at_each_moment` and `the_size_law`](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/ASmallestSize.lean). Two more hypotheses of the last two are shown on paper: K > 0 (section 5), and E² ≤ H₂K, which is the Cauchy–Schwarz inequality for E = −∫u·∆u dx. In Lean H₂ is called D, the last term of (9) is 2S, and the total of E² is Q. The files rest on Lean’s three usual axioms, propext, Classical.choice and Quot.sound.

**On paper only.** (8), (9) and (10) themselves; the inequality for the stretching behind the size law; (12); step 7; Theorems 3 to 6; sections 6 to 8; and the statements below.

**The largest speed, from E and H₂.** In three directions max|u|² ≤ c√(EH₂), with one fixed number c. It’s known as Agmon’s inequality. Split u into its waves, with û(k) the amount of the wave k. Then |u| is at most the total of |û| over all k. For the waves with |k| below R write |û| = |k|⁻¹ · |k||û|, and for the rest |k|⁻² · |k|²|û|. The Cauchy–Schwarz inequality gives a fixed number times √(RE) + √(H₂/R), because the total of |k|⁻² below R is 4πR and the total of |k|⁻⁴ above R is 4π/R. Take R = √(H₂/E).

**Some flows start below C and pass it.** Let w be a smooth start that isn’t 0 everywhere and is 0 outside some ball, and x₀ a place where |w| is largest. There |w|² has the slope 0, so (w·∇)w·w = 0. For the flow from the start Aw, at the first moment and at x₀, ½|u|² changes at the rate −A³ w·∇p_w + νA² w·∆w, with p_w the pressure of w. The starts w and −w have the same pressure. So if w·∇p_w isn’t 0 at x₀, then for w or for −w, and A large, the rate is above 0, and the largest speed rises above its value at the start. If it is 0 there, add a slow whirl h = curl( χ(|x|) (e × x) ) far away in the direction e of w(x₀), with χ smooth and 0 outside a ball, and x measured from the whirl’s centre. The two don’t meet, so their pressures add. Outside the whirl its pressure is ( 3Q_{rr} − trace Q ) / (4π · distance³), where Q holds the totals of h_ih_j over space and Q_{rr} is its value along the line to the whirl. For this whirl Q is 8 times as large along e as across it. So on the line along e the pressure is 14 over 4π · distance³, times the value of Q across. So its slope along e at x₀ isn’t 0. The whirl is slower than w at x₀, so the largest speed is still at x₀. Then zoom, so that the largest speed starts just below C and rises above it. The friction stays ν.

**Some flows start coarser than ℓ and get finer.** For the start Aw the rate of change of E/K at the first moment is ( −2νW(w) + 2AS(w) ) / K(w), with S(w) = ∫(w·∇)w·∆w dx. Take a w with S(w) above 0; the small whirl with stretching on the page about the zeros is one, with the right sign. For large A the rate is above 0, so the typical size falls at first. Then zoom, so that it starts just above ℓ.

**Proof of Theorem 5.** Let g = χ(|x|)(e × x), with χ smooth and 0 outside a ball, and f = curl g, not 0 everywhere. Then div f = 0. The momentum ∫f is 0, because f is a curl. The angular momentum ∫x × f = 2∫g is 0, because g changes its sign with x. And f has no part around the axis e, while curl f has only a part around it, so f·curl f = 0 everywhere and the helicity is 0.

Let u be the flow from the start Af with A ≥ 1, and K_f = ∫|f|². The energy never goes up, and the pressure drops out of the rate of ∫u·f, which is ν∫u·∆f + ∫u·(u·∇)f. In size it’s never above A²B, with B = ν√(K_f ∫|∆f|²) + K_f max|∇f|. At the start ∫u·f = AK_f. So up to the time K_f/(2AB) it’s at least AK_f/2. But ∫u·f = ∫curl u·g ≤ √E G with G² = ∫|g|². So E ≥ A²K_f²/(4G²) up to that time, and the total of E² is at least A³K_f⁵/(32BG⁴). If there’s a zero before that time, the total is infinite. Now zoom: λu(λ²t, λx) has the energy divided by λ, the same total of E², and the time divided by λ². Choose λ so that the energy is the given one. Then λ grows like A², the other three amounts are still 0, and the time falls below T for large A. The total of E² is still at least A³ times a fixed number. Let A grow. ∎

**Proof of Theorem 6.** “Read through averages” means this. For every smooth φ(t, x) with div φ = 0 that is 0 from some time on, ∫∫u·( ∂_tφ + (u·∇)φ + ν∆φ ) dx dt = −∫u(0)·φ(0) dx. And u is continuous in time in the norm √K.

*(a)* Let U be the smooth flow from the start, and T a time before its first zero, if there is one. Theorem 1.1 of Buckmaster, Colombo and Vicol takes any two smooth flows on [0, T] with no drift, and gives a weak solution that is the first one up to T/3 and the second one from 2T/3 on. Take U, and the flow ( a e^{−νt} sin x₂, 0, 0 ) in a box of side 2π, with a so large that at the time T it has more energy than the start had. That flow is smooth for all time, so the glued motion goes on for all time. If the glued motion were smooth up to T, it would be U, because a smooth start has only one smooth flow. But the energy of U never goes above that of the start. So it isn’t smooth. This is Remark 1.2 of their paper. Their friction is 1. If v is a motion for the friction 1, then νv(νt, x) is one for the friction ν in the same box, and a zoom gives every size of box. The motion that stays smooth, from a slow enough start, is U itself: the proof of “Small starts” holds in the box as it stands.

*(b)* Let u be a weak solution that keeps to (2) or to (3), U the smooth flow from the same start, and T a time before the first zero of U. Put z = u − U. A weak solution like this also obeys the equation in its integral form (Fabes, Jones and Rivière, 1972), so

    z(t) = −∫₀^t e^{ν(t−s)∆} P div( u⊗z + z⊗U ) ds,

with P the part that has div = 0. Up to T the speed of U is limited. With (2) so is the speed of u, and ‖z(t)‖₂ is at most a fixed number times ∫₀^t (t−s)^{−1/2} ‖z(s)‖₂ ds. With (3), E ≤ K/ℓ², and K is limited up to T, so u is limited in L⁶, the bracket is at most a fixed number times ‖z‖₂ in L^{3/2}, and the power −1/2 becomes −3/4. Both powers have a finite total near 0, so by Gronwall’s inequality for such an integral z = 0. So u = U up to the first zero of U. Then U keeps to (2) or to (3) for as long as it’s smooth, and by Theorem 1 or 2 it has no zero. Their proofs hold in the box as they stand. And since u = U, it keeps the energy balance. ∎

**At most one future.** Take two weak solutions in the sense above, with one start of finite energy, smooth or not, in the box or in all of space. (In all of space φ is also 0 outside some ball.) Suppose both keep to (2), or both keep to (3). Then they’re the same. The proof is that of (b) with the second one in the place of U: with (2) both speeds are at most C, and with (3) both are limited in L⁶ up to any finite time. The start in the preprint of November 2026 has a finite energy and isn’t in L³. If its speed were limited, or its E finite, it would be in L³.

**What’s known.** That a limited speed rules out a breakdown goes back to Leray (1934). A finite total of max|u|² is already enough (Prodi, 1959, and Serrin, 1962). That no zero and a finite total of E² are the same thing is known too. The quotient E/K has a name, the Dirichlet quotient, and it’s in use in the study of these flows (for example Constantin, Foias, Kukavica and Majda, 1997, for flows in two directions; we’ve seen that paper’s title and summary, not its text). Every piece of Theorem 3 is known, so we expect that the theorem is too. Theorem 6(a) is the theorem of Buckmaster, Colombo and Vicol ([Wild solutions of the Navier–Stokes equations whose singular sets in time have Hausdorff dimension strictly less than 1](https://arxiv.org/abs/1809.00600), 2022). We’ve read its statement and its remarks, and not its proof. That a weak solution with a limited speed is the only one is known as well. For the finite calculation we’ve read the summary of [the paper from 2007](https://arxiv.org/abs/math/0607181) and the statements of its theorems. Tao’s theorem is Theorem 1.4 of [his paper](https://arxiv.org/abs/0710.1604). We don’t claim that (4), (13), (14), (15) or Theorems 3 to 6 are new, and we haven’t searched for them in this exact form.

**Who checked it.** One Claude reader worked out every step of the first published version of this page: the laws, the first three theorems, the Lean statements against the page, and the short proofs in this appendix. That reader found that an earlier version said our own fluid has a smallest size built in. It doesn’t, and section 7 now says so. (7), (15), Theorem 3 for all time and the proof that some flows pass C came from that reader, and so did the wording of many repairs. The writer worked those four out again. Then a second Claude reader, who had no part in them, worked the four out from the start, and the inequality for the largest speed as well. The second reader found one gap, in the proof that some flows pass C, and it’s closed. Lean’s kernel compared the five Lean statements with claims that the first reader wrote from the page, and they’re the same. That reader had seen four of the five in Lean before writing the claims, and not the one for (15). Theorems 4 to 6 came after a review of the published pages. The second reader worked out Theorems 4 and 5 from the start, and proposed Theorem 6 with its proof of (b), the paragraph on what every proof of smoothness gives, and the one on a finite calculation. The first reader, who hadn’t seen those three, worked them out from the start, and Theorem 5 as well. Both asked for repairs in the words, and they’re made. The first reader then read the changed words again. A third Claude reader, who had no part in the page, then worked out its theorems again, granting the one from 2022. Later that reader worked out the paragraph on what comes after a breakdown, with its proof, and read the statements in the two preprints. No mathematician outside has read it.

**An objection, and our answer.** “You assumed what you wanted to prove.” We assumed a limit on the speed, or on the size, and we say so. For one flow, “it has a top speed of its own”, “it has a smallest size of its own” and “it has no zero” are the same thing. That’s Theorem 3. So each premise carries the load. What the page adds is what the spin costs, the limits as numbers, that the two premises come to the same thing, and the reason why the equation has no number for either: it has no speed and no size in it. These are statements about the flows that keep to (2) or to (3). They aren’t about all flows.

Written by Chris Bergstrom with significant help from Claude

# PAGE 13.5c

On the site: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-attempts.html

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

# PAGE 13.5b

On the site: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-own-fluid.html

Navier–Stokes · Proof

## Our Own Fluid Stays Smooth: The Proof

We built a fluid out of particles that never reach the speed of light, and this page is the whole proof that it stays smooth for all time.

### What we proved

This is our own fluid. It isn’t the official Navier–Stokes equation, and this proof doesn’t answer the official question.

Start it off smoothly, in all of space or in a box with joined faces, with very few very fast particles. Then it can go on in exactly one way. The population of particles stays smooth for all time, and so do the density, the energy and the flows you read from it. No particle reaches the speed of light, and number, energy and momentum are kept. On a finite region the same holds until something from outside can have arrived. In the box, with fluid everywhere and the particles starting in local equilibrium, the velocity and the pressure stay smooth too.

What keeps it smooth is the particles. It stays smooth even if they never meet, because then each one just goes on in a straight line. We chose a rate of meeting that doesn’t spoil that. If you’d rather not choose, and take whole grains that may do anything when they meet, you lose the smoothness, and every reading still stays finite. That’s another theorem, on a page of its own. (page 13.5e in this file)

The proof is on paper. Lean, a program that checks proofs, holds only some pieces of it: the number inequalities of the key estimate, the growth lemma, and the step that rules out a last time. Theorem R itself isn’t in Lean.

### The idea in five steps

1. One reader reads no energy flow. At every point with matter there’s exactly one moving reader who reads no energy flowing either way. That reader’s readings set the friction.
2. The balances hold. Set up like that, collisions don’t make or lose any number, energy or momentum.
3. Collisions can’t pile the particles up. What they send back is at most a fixed number times the largest value that was there. That number doesn’t depend on how fast or how dense the fluid is. This is the key estimate, (5.1).
4. So nothing grows without end in a finite time. The population and all its changes have a bound on every finite time.
5. There’s no last time. A smooth start always goes on for a short time. If there were a last time, step 4 would give a smooth start just before it, with room to go past it.

### 1. The fluid, and the letters

From here on this page is the full proof. This section defines the fluid and its letters. R1 to R6 are the six steps of the proof (2.3), and letters that belong to one step are defined there.

#### 1.1 The sixteen directions

A place is (Ct, x, ξ): time, three directions of space, and twelve internal directions ξ. C is the speed of light. There is no gravity: the clock factor is 1 and the ruler factor is 1 everywhere, and the ruler in space is flat. The internal directions keep one fixed ruler of their own, and their measure dν_K has total 1. K is the reference reader. K stands still and adds up every balance on this page.

#### 1.2 A particle

Every particle has the same rest energy E₀ > 0, which in our physics is the energy of a wave in its internal directions. The proof uses only that E₀ is one fixed number above 0. With the momentum p in the three directions of space, its energy is e = √(E₀² + C²|p|²) and its velocity is v = C²p/e. So C|p| < e, and |v| < C at every momentum.

#### 1.3 The population

The fluid is a population g(t, x, p) ≥ 0: the density of particles for each unit of the volume of place d³x, of the volume of momentum d³p and of the internal measure dν_K. This is a premise of the model. The population is the same at every internal position, and nothing flows along the internal directions: on the sixteen directions a particle’s velocity is (v, 0₁₂). Write dλ = d³p dν_K. Since dν_K has total 1 and g does not depend on ξ, each sum over dλ is the sum over d³p.

Where the internal directions stand: in the measure, in every sum, and in the path of a particle, where their part is 0₁₂. They close on themselves, and g is the same at every place along them. They set one thing: the number E₀. No other line of the proof is changed by them.

#### 1.4 What K reads at a point

    N = ∫ g dλ, J = ∫ v g dλ, E = ∫ e g dλ, F = C² ∫ p g dλ, S = C² ∫ (p⊗p/e) g dλ.

N is the number density and J the flow of number. E is the energy density and F the energy flow. F/C² is the density of momentum and S its flow. S is symmetric and never negative: a·Sa = C² ∫ (a·p)²/e g dλ ≥ 0.

A point with no matter is one where N = 0. A continuous g ≥ 0 is then 0 at every momentum at that point, so all readings are 0.

#### 1.5 A reader who moves

Take a reader who moves at the velocity a, |a| < C, and put γ_a = (1 − |a|²/C²)^{−1/2}. That reader reads the particle’s energy ε_a = γ_a(e − a·p) and a momentum q with ε_a = √(E₀² + C²|q|²). Across a, q is p. Along a, q is γ_a(p − |a|e/C²). The volumes of momentum obey

    d³q = (ε_a/e) d³p, and back again e = γ_a(ε_a + a·q). (1.1)

ε_a/e = γ_a(1 − a·v/C²) lies between γ_a(1 − |a|/C) > 0 and 2γ_a.

This is a choice, and we name it: a moving reader’s readings at one point use that reader’s own moments. A length along the motion then reads 1/γ_a of its length at rest, and lengths across the motion do not change. The choice acts in four places, all in 1.6 and 1.7: the density n, the rate ν(n), the matching of g*, and the factor ε/e. A moving reader reads one particle, or the particles at one point. No moving reader reads a whole system here.

Both readers read the same population. Take particles of one velocity v that fill the volume d³x_a at one moment of reader a. In K’s places and times that moment is dt = a·dx/C², and d³x = γ_a d³x_a. Followed back to one moment of K, dx becomes (I₃ − v⊗a/C²)dx. So for K they fill γ_a(1 − a·v/C²) d³x_a = (ε_a/e) d³x_a. dν_K is the same for both, since a has no part along the internal directions. With (1.1), the volume of place times the volume of momentum is the same for both readers, and so is g, the number of particles for each unit of it.

#### 1.6 The collisions

This is the second premise of the model. At a point with matter let V be the velocity of the one reader, moving below C, who reads no energy flow. With ε = ε_V, that reader reads the density n = ∫ (ε/e) g dλ and the energy density w = ∫ (ε²/e) g dλ. The local equilibrium is g* = B exp(−ε/θ), with B and θ set so that g* has the same n and the same w. R1, in section 3, shows that V, B and θ exist and are the only ones.

In that reader’s clock the population at each momentum relaxes toward g*. The rate ν(n) depends on the density n alone and is the same for every momentum. It has three properties, and nothing else about it is used:

- (ν1) 0 ≤ ν(n) ≤ 1/τ₀ for one time τ₀ > 0. If one τ₀ serves, so does every smaller one. One is chosen here and kept through the whole proof;
- (ν2) ν is smooth for n > 0;
- (ν3) ν and each of its derivatives go to 0 faster than every power of n as n goes to 0.

By (ν3), ν set to 0 at n = 0 is smooth on n ≥ 0 and has all derivatives 0 there.

One such rate is ν(n) = exp(−n_c/n)/τ₀ with n_c > 0. The rate ν = 0 is allowed too: then the particles never meet. A constant rate above 0 is not, because it does not fade in thin fluid. A rate in proportion to n is not either: it fades too slowly and has no ceiling.

In form this is a textbook model, the relaxation model of Anderson and Witting (1974). The three properties are ours. Collisions make and destroy no particles, and nothing leaves as light.

Why this reader? The reader who reads no flow of number is in general a different one. Only with the reader of no energy flow do collisions keep energy and momentum for every population. 4.5 shows what goes wrong with the other one.

#### 1.7 The equation

    ∂_t g + v·∇g = Q[g], Q[g] = G − L g, G = (ε/e) ν(n) g*, L = (ε/e) ν(n), (1.2)

and Q = G = L = 0 at a point where there is no matter. It holds in flat space, with no walls and no outside force.

In words: each particle moves in a straight line at its own speed, below C. Collisions push the population at each point toward the local equilibrium, at a rate measured by the clock that moves with the fluid there.

The factor ε/e is the time that the moving reader reads between two points of the particle’s path, for each unit of K’s time. It is γ_V(1 − V·v/C²), so it depends on the particle. With 1/γ_V in its place, collisions would in general not keep the number of particles (4.5).

Where there is no matter g is 0, its smallest value. So its rate of change from place to place is 0 there too, and by (1.2) so is its rate of change in time. Matter can still arrive later. No force acts between separated particles: they act on each other only where they meet.

#### 1.8 Short letters

p₀ = E₀/C, X = e/E₀ ≥ 1, u = p/p₀, so X = √(1 + |u|²). U = v/C = u/X. b = V/C. y = q/p₀ and r = ε/E₀ = √(1 + |y|²), both for the reader V. Θ = θ/E₀. ω = w/E₀. ρ = ε/e = r/X. γ without a letter is the γ of V. In these units, by (1.1),

    r = γ(X − b·u), X = γ(r + b·y), so X ≤ 2γr. (1.3)

The largest value of a quantity always means its least upper bound. It need not be reached.

#### 1.9 A start, and a solution

An admissible start is a population g_{in} ≥ 0, smooth in place and momentum. It and each of its derivatives stay bounded, over all places and momenta at once, when multiplied by any power (0, 1, 2 and up) of the size of the momentum. No falling-off is asked at far-away places: a fluid that fills space and a fluid surrounded by empty space are both allowed. On a region D, open and bounded, the same is asked, with the bounds holding on every closed, bounded part of D, each part with numbers of its own.

A solution on all of flat space, on a time interval, is a g ≥ 0, smooth in time, place and momentum, that obeys (1.2) at every point and begins at the admissible start. The bounds of an admissible start hold for it at every time: for every time T in the interval, each of them has one number that holds from 0 to T. The number may grow with T, and each bound has its own.

A solution on the part reached from D only (1.10) is the same, with “every point” meaning every point of that part, the start given on D, and the bounds holding on every closed, bounded piece of that part, each piece with numbers of its own. “Exactly one solution” means: one in this class.

Since X^k ≤ 2^{k/2} max(1, |u|^k) and |u| ≤ X, the bounds with powers of |p| are the same as bounds with powers of X.

#### 1.10 A finite region, and the box

D is an open, bounded region of flat space. The part reached from D only is every place x in D with every time t ≥ 0 for which Ct is less than the distance from x to the edge of D. What comes in through the edge of D is not covered.

The box with joined faces has the periods ℓ₁, ℓ₂, ℓ₃ > 0 along the three directions of space. What leaves through one face comes back in through the opposite face. It is the same as one fluid copied side by side without end, each copy doing the same. So the box is finite and has no edge. An admissible start on the box is an admissible start on all of flat space that repeats with these periods, and a solution on the box is a solution on all of flat space that repeats.

#### 1.11 The test of conservation

Take a bounded region, its surface made of finitely many smooth pieces, and an interval of time. The test asks that what is inside at the end is what was inside at the start, plus what came in through the surface, minus what went out. It is asked of number, energy, momentum and angular momentum. Electric charge and baryon number are each a fixed multiple of the number here, since there is one kind of particle and none is made or destroyed. One reader, K, adds up, at K’s own moments.

#### 1.12 What is chosen here, and where the proof uses it

| What is chosen | Where the proof uses it |
|---|---|
| The fluid is made of particles, as a population over all momenta | Everywhere |
| The population is the same at every internal position | 1.3: each sum over dλ is one over d³p |
| Nothing flows along the internal directions | (4.3), and the paths in 6.1 and 7.5 |
| The population is smooth and its change is fixed in advance. Single collisions are not followed | Everywhere |
| The population is not derived from the joint wave of all the particles, the one wave that describes them together in our physics | The equation is where the proof begins. How to get from that wave to the population is open |
| No gravity: clock factor 1, ruler factor 1, flat ruler | Straight paths in 6.1, 7.2, 7.5 |
| Relaxation friction, with a rate that has (ν1), (ν2) and (ν3) | (4.1) from the match of g*. R3 from its form. (ν1) in (4.2), (6.1), 7.2 and 7.3. (ν2) in 6.5 to 6.7. (ν3) in 6.6 and 6.7 |
| Collisions keep the number, and no light leaves | ℛ₁ = 0 in (4.1): the number is kept. ℛ_e = 0 in (4.1): nothing leaves as light |
| One kind of particle, no walls, no outside force | The left side of (1.2) |
| A moving reader’s readings at one point use that reader’s own moments | (1.1), so all of section 3, and the factor ε/e |
| No force between separated particles | Q at a point uses that point only: 7.5, 7.9, 8.2, 8.3 |
| The start falls off faster than every power of the momentum | (6.2), and every order of R4 and R5 |

### 2. What is proved

#### 2.1 Theorem R

For every rate with the three properties of 1.6:

1. On all of flat space. For every admissible start there is exactly one solution. It exists for all time. Every particle’s speed stays below C. The test of conservation passes for every bounded region of 1.11 and every interval.
2. On a finite region D. For every start admissible on D there is exactly one solution on the part reached from D only. There every particle’s speed stays below C, and the test passes for every region of 1.11 and every interval inside that part. At a place x this covers the times t for which Ct is less than the distance from x to the edge of D.
3. On a box with joined faces. For every admissible start on the box there is exactly one solution on the box. It exists for all time, and every particle’s speed stays below C. The test passes for number, energy and momentum for every region of 1.11 in the box and every interval, and for angular momentum for regions inside one copy of the box, with the faces taken as part of the surface. For a region that goes round the box the last one fails in general (8.3).

Form 1 is about a space without end. Form 2 is on a finite region, and lasts at each place until something from outside D can have reached it. After that the start on D need not fix what happens there any longer, and the theorem says nothing. Form 3 is finite and lasts for all time.

#### 2.2 What is smooth

The population is smooth, and so are the readings N, E, F and S made from it. The fluid’s velocity V exists only where there is matter, and it need not be smooth where fluid meets empty space. Section 9 gives the case where there is fluid everywhere: there the velocity and the pressure are smooth as well.

#### 2.3 The chain

- R1, one reader and one equilibrium, gives R2, the test of conservation.
- R1 gives R3, the key estimate, and R3 gives R4, bounds on every finite interval.
- The estimates of R4 give R5: a solution for a short time, only one, and how far anything reaches.
- R4 and R5 give R6, no last time, and with R2 the theorem.

### 3. R1: one reader who reads no energy flow, and one equilibrium

At one point with matter let g ≥ 0 be measurable in p, with 0 < N and E finite. Nothing else is asked. Since |v| < C and C|p| < e, all readings are finite, and |F| < CE.

#### 3.1 The condition

For |a| < C put h(a) = E − a·F/C² = ∫ e(1 − a·v/C²) g dλ. The energy flow that reader a reads is C² ∫ q (ε_a/e) g dλ. By (1.1) it is γ_a(F − Sa) across a, and γ_a²[(F − Sa) − h(a)a] along a. So it is 0 exactly when

    F − Sa = h(a) a. (3.1)

#### 3.2 There is one

The energy density that reader a reads is

    W(a) = ∫ (ε_a²/e) g dλ = γ_a² (E − 2a·F/C² + a·Sa/C²) = γ_a² ∫ e(1 − a·v/C²)² g dλ. (3.2)

By Cauchy and Schwarz h(a)² ≤ E · W(a)/γ_a². And h(a) ≥ E − |F|/C > 0. So W(a) ≥ γ_a²(E − |F|/C)²/E, which grows without end as |a| → C. W is continuous, so it has a smallest value at some V with |V| < C. There the gradient of (1 − |a|²/C²)W(a) = E − 2a·F/C² + a·Sa/C² gives SV − F + W(V)V = 0. Put that into (3.2): (1 − |V|²/C²)W(V) = h(V) − |V|²W(V)/C², so W(V) = h(V). This is (3.1) at a = V.

#### 3.3 There is only one

Let V be any solution of (3.1) and w = h(V). As in 3.2, W(V) = w > 0. Multiplying out, with SV = F − wV and V·F = C²(E − w),

    (1 − |a|²/C²)(W(a) − w) = (a − V)·(S + w)(a − V)/C² for every |a| < C. (3.3)

S + w is positive, so W(a) > w for a ≠ V. Every solution of (3.1) is therefore the one place where W is smallest. There is one.

#### 3.4 Sizes

n = ∫ (ε/e) g dλ = γ(N − V·J/C²) > 0 and w = W(V) = E − V·F/C². From h(V)² ≤ E w/γ²,

    γ² w ≤ E. (3.4)

And w − nE₀ = ∫ (ε − E₀)(ε/e) g dλ > 0, since ε = E₀ at one momentum only and g is a density with N > 0. So 0 < nE₀ < w.

#### 3.5 The equilibrium in the moving reader’s momentum

Write ĝ(y) for g at the momentum p that belongs to y. By (1.1), with d³y the volume of y,

    n = p₀³ ∫ ĝ d³y, ω = p₀³ ∫ r ĝ d³y, ∫ y ĝ d³y = 0. (3.5)

The last is (3.1). For Θ > 0 let

    s = (r − 1)/Θ, Z(Θ) = ∫ e^{−s} d³y, ⟨f⟩ = Z⁻¹ ∫ f e^{−s} d³y, μ(Θ) = ⟨r⟩. (3.6)

In e^{−s} the letter e is the number 2.718…, not the energy. So it is in every power of e below, and where e stands as a plain factor in 5.3, 5.4 and 6.3. g* = B e^{−ε/θ} has the density n and the energy density w exactly when

    g* = (n/(p₀³Z(Θ))) e^{−s} and μ(Θ) = ω/n. (3.7)

#### 3.6 Two facts on μ, for every Θ > 0

The divergence of y e^{−s} is (3 − |y|²/(Θr)) e^{−s}, and |y|²/r = r − 1/r. Its sum over all y is 0, since the surface term dies off. So

    ⟨r − 1/r⟩ = 3Θ. (3.8)

As r − 1 ≤ r − 1/r = (r − 1)(1 + 1/r) ≤ 2(r − 1):

    (3/2)Θ ≤ μ − 1 ≤ 3Θ, and μ = 3Θ + ⟨1/r⟩ > 3Θ. (3.9)

Changing Θ changes ⟨f⟩ at the rate (⟨fr⟩ − ⟨f⟩⟨r⟩)/Θ², for f that does not depend on Θ. With f = r − 1/r, (3.8) gives 3Θ² = ⟨fr⟩ − ⟨f⟩⟨r⟩. For two values r, r′ ≥ 1, (r − r′)(f − f′) = (r − r′)²(1 + 1/(rr′)) lies between (r − r′)² and 2(r − r′)². Half its sum over two copies of the average is ⟨fr⟩ − ⟨f⟩⟨r⟩. So ⟨r²⟩ − ⟨r⟩² ≤ 3Θ² ≤ 2(⟨r²⟩ − ⟨r⟩²), and since dμ/dΘ = (⟨r²⟩ − ⟨r⟩²)/Θ²,

    3/2 ≤ dμ/dΘ ≤ 3 for every Θ > 0. (3.10)

#### 3.7 Exactly one equilibrium

By (3.9) μ → 1 as Θ → 0 and μ → ∞ as Θ → ∞, and by (3.10) it grows. So μ takes each value in (1, ∞) once. ω/n > 1 by 3.4. So Θ and B are fixed, and there is one pair.

#### 3.8 Smooth

The equation Sa − F + W(a)a = 0 has at a = V the derivative S + w, because the gradient of W is 0 there. S + w can be inverted. So V depends smoothly on the readings near every matter reading, and with it n, w, Θ (by (3.10)) and B. Nothing is said here about points with no matter.

R1 is proved.

### 4. R2: the test of conservation

#### 4.1 At a point

For φ = 1, e or p let ℛ_φ = ∫ φ Q dλ. At a point with no matter Q = 0, set before anything else. At a point with matter, in the moving reader’s momentum, by (1.1),

    ℛ_φ = ν(n) ∫ φ (ĝ* − ĝ) d³q.

ĝ* and ĝ have the same sum, the same sum with ε, and the same sum with q: for ĝ* the last is 0 because it is even in q, for ĝ it is 0 by (3.5). 1, e = γ(ε + V·q) and p, whose parts are q across V and γ(q + |V|ε/C²) along V, are each made of 1, ε and q with factors that do not depend on q. So at every point with matter, whatever ν(n) is, 0 included,

    ∫ (ĝ* − ĝ) d³q = 0, ∫ e (ĝ* − ĝ) d³q = 0, ∫ p (ĝ* − ĝ) d³q = 0, (4.0)

and with them

    ℛ₁ = 0, ℛ_e = 0, ℛ_p = 0 at every point. (4.1)

#### 4.2 The size of the collision term

At a point with matter ∫ e (ε/e) g dλ = ∫ ε g dλ = γ(E − V·F/C²) = γw. By the second equation of (4.0) the same holds for g*, also where ν(n) = 0. So by (3.4)

    ∫ e |Q| dλ ≤ 2ν(n)γw ≤ 2E/τ₀. (4.2)

#### 4.3 The balances at a point

Let g be a solution. On a closed, bounded piece of its domain the bounds of 1.9 give, for one k > 4, g ≤ M X^{−k} and |∇g| ≤ M X^{−k}, and ∫ e X^{−k} dλ is finite. So the readings may be differentiated in place under the sum. By (1.2) and (4.2) ∫ e|∂_t g| dλ is bounded there too, so sums over time and momentum may change places. Adding up (1.2) with φ = 1, e, p, and using that the velocity along the internal directions is 0,

    ∂_t N + ∇·J = 0, ∂_t E + ∇·F = 0, ∂_t(F/C²) + ∇·S = 0. (4.3)

#### 4.4 Regions and intervals

Let 𝒜 be a bounded region whose surface is made of finitely many smooth pieces with outward direction 𝐧, and let it and its surface stay in the domain from t₁ to t₂. Take φ = 1, e, p or (x − O)×p with a fixed point O. Along a particle’s path none of the four changes; for the last, v×p = 0. So (1.2) times φ, added up over momentum, region and time, gives

    [inside at t₂] − [inside at t₁] + [what went out through the surface, less what came in] = ∫∫ ℛ_φ d³x dt, (4.4)

with ℛ for the last φ equal to (x − O)×ℛ_p. The right side is 0 by (4.1). This is the test of 1.11, with number, momentum and angular momentum beside energy. One reader, K, adds up, at K’s own moments.

#### 4.5 It can fail

Three changes to the friction make the test fail. First, keep B and V and raise θ by one part in a thousand in g*, where ν(n) > 0. Then g* is larger at every momentum, and ℛ₁ > 0 and ℛ_e > 0: the fluid gains number and energy with nothing coming in. The other two, where the rate is above 0:

- The wrong reader. Let V′ ≠ V be the reader who reads no flow of number, and match g* to the n and w that V′ reads. The sums of 1 and of that reader’s energy still agree. The sum of that reader’s momentum is 0 for g* and, by 3.3, not 0 for g. So momentum is not kept.
- The wrong factor. Put 1/γ in place of ε/e. The sum of g* over d³p is γn, since e/ε = γ(1 + V·q/ε) and the second term adds up to 0. So ℛ₁ = ν(n)(n − N/γ). This is not 0 in general, and it can have either sign.

#### 4.6 What this does not show

The friction keeps energy and momentum at each point in the sum over the population. It does not follow single collisions, so nothing is shown here about each collision by itself.

R2 is proved for every solution, on whichever of the three domains it is given. For the box, 8.3 says what a region is there.

### 5. R3: the return term is bounded by the population

This is the key estimate. Let k > 4 be real. At a point with matter let g ≥ 0 be measurable and let P be the largest value of X^k g over all momenta there, P finite. Then at every momentum

    X^k (ε/e) g* ≤ C_k P, C_k = 8^{k−1} k^k e^{2−k} (k − 1)/(k − 4). (5.1)

C_k depends on k alone. With (ν1), X^k G ≤ C_k P/τ₀. At a point with no matter both sides are 0.

#### 5.1 R1 applies

E ≤ E₀ P ∫ X^{1−k} dλ ≤ E₀ K_k P, where

    K_k = 4πp₀³ (1/3 + 1/(k − 4)): (5.2)

|u|² on |u| ≤ 1 and |u|^{3−k} beyond bound the integrand.

#### 5.2 What is known of ĝ

Let m = n/p₀³ and μ = ω/n. By (3.5) and X = γ(r + b·y),

    ∫ ĝ d³y = m, ∫ X ĝ d³y = γ m μ, X^k ĝ ≤ P. (5.3)

The second holds because ∫ yĝ d³y = 0; that is where the choice of the reader enters. By (3.5) and (3.9) the mean of 1 + s over the population is

    m⁻¹ ∫ (1 + s) ĝ d³y = 1 + (μ − 1)/Θ ≤ 4. (5.4)

#### 5.3 A volume

For β ≥ 1, 1 + s ≤ β means r − 1 ≤ Θ(β − 1), hence |y|² = (r − 1)(r + 1) ≤ β²Θ(2 + Θ). So the volume of {1 + s ≤ β} is at most β³W₁, with W₁ = (4π/3)(Θ(2 + Θ))^{3/2}, and for β = 2 the ball of volume W₁ is {s ≤ 1}. Two things follow. First Z ≥ e⁻¹W₁. Second, writing (1 + s)^{1−k} = (k − 1)∫_{1+s}^∞ β^{−k} dβ and changing the order,

    ∫ (1 + s)^{1−k} d³y ≤ (k − 1) W₁ ∫₁^∞ β^{3−k} dβ = W₁(k − 1)/(k − 4) ≤ e Z (k − 1)/(k − 4). (5.5)

#### 5.4 The speed of the fluid drops out

Write X = (1 + s)^{(k−1)/k} · (X^k (1 + s)^{1−k})^{1/k} and use Hölder’s inequality with the exponents k/(k − 1) and k for the average over ĝ/m. By (5.3), (5.4) and (5.5),

    (γμ)^k ≤ 4^{k−1} m⁻¹ ∫ X^k (1 + s)^{1−k} ĝ d³y, so

    (m/Z)(γμ)^k ≤ 4^{k−1} e (k − 1)/(k − 4) P. (5.6)

#### 5.5 Back to K

X ≤ 2γr by (1.3). By (3.9) 1 ≤ μ and Θ ≤ μ, so r = 1 + Θs ≤ μ(1 + s). And (1 + s)^k e^{−s} ≤ k^k e^{1−k}. With ε/e = r/X and γ ≥ 1,

    X^k (ε/e) g* = X^{k−1} r (m/Z) e^{−s} ≤ 2^{k−1} γ^{k−1} r^k (m/Z) e^{−s}

    ≤ 2^{k−1} (γμ)^k (m/Z) (1 + s)^k e^{−s} ≤ 2^{k−1} k^k e^{1−k} (m/Z)(γμ)^k,

and (5.6) gives (5.1).

R3 is proved. No symmetry of g, no lowest density and no bound on V was used.

### 6. R4: bounds on every finite interval

Here g is a solution on all of flat space, on [0, T), T finite or not. P_k(t) is the largest value of X^k g over all places and momenta at the time t.

#### 6.1 R4 (a): every power of the momentum

Follow a particle’s path: g(t, x, p) = g(0, x − tv, p) + ∫₀^t (G − Lg)(t′, x − (t − t′)v, p) dt′. L g ≥ 0 may be left out. X does not change on the path. With R3 at each point,

    P_k(t) ≤ P_k(0) + (C_k/τ₀) ∫₀^t P_k(t′) dt′, k > 4. (6.1)

P_k is at least 0, bounded on every [0, T′] with T′ < T (1.9), and measurable, as the largest value over countably many continuous functions of t.

The growth lemma. Let P ≥ 0 on [0, T) be measurable, bounded on every [0, T′] with T′ < T, and let P(t) ≤ P(0) + c∫₀^t P for every t there, with c ≥ 0. Then P(t) ≤ P(0)e^{ct}. To see it, put the inequality into itself m times. With M a bound of P on [0, t], P(t) ≤ P(0) ∑_{i<m} (ct)^i/i! + M(ct)^m/m!, and the last term goes to 0 as m grows. If the inequality holds at the end T of a closed interval too, the bound does: put it into the integral. The lemma for [0, T) is in Lean (see the appendix). So

    P_k(t) ≤ P_k(0) exp(C_k t/τ₀). (6.2)

#### 6.2 Bounds at one point, with no lowest density

Fix q ≥ 5 and A > 0. (This q is a number, a power of X; it is not the momentum of 1.5.) Take any g ≥ 0, measurable, with X^q g ≤ A at every momentum of one point with matter. It need not belong to a solution. Put n₊ = K_q A and η = 1 + n₊/n. Constants c below depend on q, A, p₀ and the orders named, never on n, V, Θ or the momentum.

- nE₀ < w ≤ E ≤ E₀n₊ by 3.4, (3.2) at a = 0 and (5.2). So n ≤ n₊ and η ≤ 2n₊/n.
- γ² ≤ E/w ≤ n₊/n ≤ η.
- (S + w)⁻¹ ≤ 1/w < 1/(nE₀).
- Θ < μ/3 = ω/(3n) ≤ n₊/(3n) by (3.9).
- Θ from below. ĝ ≤ A since X ≥ 1. The ball |y| ≤ R with R³ = 3n/(8πp₀³A) holds at most p₀³A(4π/3)R³ = n/2 of the density. So at least half lies outside, and μ − 1 ≥ ½(√(1 + R²) − 1). R is bounded by a number of q, since n ≤ K_qA. So μ − 1 ≥ cR², and Θ ≥ (μ − 1)/3 ≥ c(n/n₊)^{2/3}.

Together

    n ≤ n₊, γ² ≤ η, Θ + 1/Θ ≤ cη. (6.3)

#### 6.3 Derivatives of μ and Z by Θ

Let m_j = ⟨s^j⟩. By 5.3 and with D_j = largest value of (1 + s)^{j+4}e^{−s},

    ⟨(1 + s)^j⟩ ≤ Z⁻¹ D_j ∫ (1 + s)⁻⁴ d³y ≤ Z⁻¹ D_j · 4W₁ ∫₁^∞ β⁻⁵β³ dβ ≤ 4e D_j,

a number of j alone, for every Θ > 0. From (3.6)

    Θ dm_j/dΘ = m_{j+1} − m₁ m_j − j m_j, Θ Z′/Z = m₁, dμ/dΘ = m₂ − m₁². (6.4)

So Θ^{i−1} times the i-th derivative of μ, i ≥ 1, and Θ^i Z times the i-th derivative of 1/Z are polynomials in the m_j with whole coefficients. Hence

    |d^iμ/dΘ^i| ≤ c_i Θ^{1−i} (i ≥ 1), |d^i(1/Z)/dΘ^i| ≤ c_i Θ^{−i}/Z, 1/Z ≤ e/W₁ ≤ cη^{3/2}. (6.5)

#### 6.4 Derivatives by the readings

Let z = (N, J/C, E/E₀, F/(CE₀), S/E₀), fourteen numbers, each at most n₊ in size. Write Σ = S/E₀, f = F/(CE₀), j = J/C, χ = E/E₀. Then (Σ + ω)b = f, n = γ(N − b·j), and ω = γ²(χ − 2b·f + b·Σb) is smallest at b, so its change comes from z alone:

    dω = γ²(dχ − 2b·df + b·dΣ b),

    db = (Σ + ω)⁻¹(df − dΣ b − b dω), dγ = γ³ b·db,

    dn = (N − b·j)dγ + γ(dN − b·dj − j·db),

    d(Σ + ω)⁻¹ = −(Σ + ω)⁻¹(dΣ + dω)(Σ + ω)⁻¹, d(1/n) = −dn/n². (6.6)

Every factor on the right is at most a power of η. Differentiating again brings the same factors. So every derivative by z of ω, b, γ, n, 1/n and ω/n is at most a power of η. Θ is fixed by μ(Θ) = ω/n. Differentiating i times, the highest derivative of Θ stands with the factor dμ/dΘ ≥ 3/2, and the others with derivatives of μ that (6.5) and (6.3) bound by powers of η. By induction on i every derivative of Θ, of 1/Θ and of 1/Z(Θ) by z is at most a power of η.

#### 6.5 The two terms

Let D_p = p₀∂_p. X = √(1 + |u|²) gives |D_p^β X| ≤ cX^{1−|β|} and |D_p^β U| ≤ cX^{−|β|}. With ρ = γ(1 − b·U), s = (γ(X − b·u) − 1)/Θ and

    G = ρ ν(n) (n/(p₀³Z)) e^{−s}, L = ρ ν(n):

a derivative D_z^i D_p^β of G is a finite sum of terms, each a product of a power of η at most, a derivative of ν of order at most i, a power X^l with l ≤ i, and e^{−s}. By (1.3) and r ≤ (1 + Θ)(1 + s), X ≤ 2γ(1 + Θ)(1 + s), so X^{q+i}e^{−s} is at most a power of η. Hence for all orders with i + |β| ≤ m there is a whole number d that depends on m and q only, with

    X^q |D_z^i D_p^β G| + |D_z^i D_p^β L| ≤ c η^d ∑_{j ≤ i} |ν^{(j)}(n)| at every momentum. (6.7)

This is where a lowest density could have entered, through η. It is removed now, by (ν3) and nothing else.

#### 6.6 The rate removes η

By (ν3) Taylor’s formula at n = 0 gives, for every whole number a ≥ 0, |ν^{(j)}(n)| ≤ n^{d+a} times the largest value of |ν^{(j+d+a)}| on [0, n₊]. Since η ≤ 2n₊/n,

    X^q |D_z^i D_p^β G| + |D_z^i D_p^β L| ≤ c_a n^a for every a ≥ 0, i + |β| ≤ m. (6.8)

c_a depends on m, q, a, A, p₀ and the largest values of finitely many derivatives of ν on [0, n₊]. The cap A may be made larger: the bound for a larger cap holds for the smaller one.

#### 6.7 Where fluid meets empty space

Let h ≥ 0 be smooth in place and momentum with all its bounds, X^k times every derivative bounded for every k. Its readings are smooth. Where there is matter G[h] and L[h] are smooth by 3.8. At a place x₀ with no matter E is 0, its smallest value, so nE₀ ≤ E ≤ c|x − x₀| near it. Every derivative of G[h] or L[h] by place and momentum at places with matter is a sum of products of a derivative in (6.8) and derivatives of the readings. With a = 2 it is at most c|x − x₀|², at every momentum. So G and L, set to 0 where there is no matter, have at x₀ every derivative, and it is 0: by induction on the order, the difference quotient of each derivative goes to 0. So G[h], L[h] and Q[h] are smooth across the edge of the matter. V, γ, Θ and B get no value there. If h is smooth in time as well, the same holds with |t − t₀| + |x − x₀| in place of |x − x₀|.

#### 6.8 The derivatives of the two terms by those of the population

Let D_x = Cτ₀∂_x and let 𝒴_m[h] be the largest value of X^q |D_x^α D_p^β h| over places, momenta and |α| + |β| ≤ m. Each entry of z is a sum over momentum of at most X h, so |D_x^δ z| ≤ K_q 𝒴_{|δ|}[h]. By the chain rule D_x^α D_p^β of G[h] or L[h] is a finite sum of products of one derivative in (6.8) and derivatives of z whose orders add to |α|. At most one of them has the order m, for m ≥ 1. So

    X^q |D_x^α D_p^β G[h]| + |D_x^α D_p^β L[h]| ≤ a + b 𝒴_m[h], |α| + |β| ≤ m, m ≥ 1, (6.9)

where a and b are numbers that depend on q, m, the cap A ≥ X^q h, 𝒴_{m−1}[h], E₀, C, τ₀ and finitely many derivatives of ν.

#### 6.9 R4 (b): every derivative by place and momentum

Take H finite, and T itself for H if T is finite. For t ≤ H, t < T, (6.2) gives the cap A = max(P_q(0), 1)·exp(C_qH/τ₀) for X^q g. That is the case m = 0. Let m ≥ 1 and suppose the bounds for m − 1 hold. Differentiating (1.2),

    (∂_t + v·∇) D_x^α D_p^β g = D_x^α D_p^β (G − Lg) − τ₀⁻¹ ∑_{0<σ≤β} binom(β,σ) (D_p^σ U)·D_x D_x^α D_p^{β−σ} g. (6.10)

The last derivatives have the order |α| + 1 + |β| − |σ| ≤ m, and D_p^σ U is bounded. In D_x^α D_p^β(Lg) the terms are: all derivatives on L, times g ≤ A; all on g, times L, which (6.8) bounds; and products of lower orders. So by (6.9) X^q times the right side is at most a + b𝒴_m(t), with new a and b > 0 that do not depend on t. X^q does not change along the path. Adding up along the path and taking the largest value,

    𝒴_m(t) ≤ 𝒴_m(0) + ∫₀^t (a + b𝒴_m) dt′. (6.11)

𝒴_m is measurable and bounded on every [0, T′] with T′ < T, as P_k is. The growth lemma for 𝒴_m + a/b gives 𝒴_m(t) ≤ (𝒴_m(0) + a/b)e^{bH}. By induction every derivative by place and momentum, times every power of X, is bounded by one number on all of [0, H], t < T. The number depends on H, the orders, E₀, C, τ₀, ν and finitely many bounds of the start. It uses nothing about the end T.

#### 6.10 R4 (c): every derivative by time

∂_t g = −v·∇g + Q has all the bounds just found. If they hold for all derivatives with up to j changes in time, then by 6.7 and (6.8), with changes in time and place treated alike, they hold for ∂_t^j Q, and so for ∂_t^{j+1} g = −v·∇∂_t^j g + ∂_t^j Q.

R4 in one sentence. For a solution on [0, T), T finite, and for every j, α, β, k there is one number that bounds X^k |∂_t^j ∂_x^α ∂_p^β g| at every place, every momentum and every t in [0, T).

R4 is proved.

### 7. R5: a solution for a short time, only one, and reach

#### 7.1 Two populations at one point

For a population h let |h| here be the largest value of X^q|h| over the momenta of the point, q ≥ 5.

Lemma. Let h, h′ ≥ 0 be continuous in p with |h|, |h′| ≤ A. Then

    X^q|G[h] − G[h′]| ≤ κ₁|h − h′|, |L[h] − L[h′]| ≤ κ₂|h − h′|, 0 ≤ L ≤ κ₃,

    X^q|Q[h] − Q[h′]| ≤ Λ|h − h′|, Λ = κ₁ + Aκ₂ + κ₃. (7.1)

The numbers depend on q, A, E₀, C and ν alone.

*Proof.* Let h_σ = (1 − σ)h + σh′, 0 ≤ σ ≤ 1. It is at least 0 and has the cap A, and its readings z_σ are on the straight line from z to z′, |z′ − z| ≤ K_q|h − h′|. If neither has matter, all is 0. If one has matter, h_σ has matter for 0 < σ < 1, and there (6.8) with i = 1, a = 0 bounds X^q|dG/dσ| and |dL/dσ| by c|z′ − z|. At an end with matter G and L are continuous in σ by 3.8. At an end with no matter nE₀ ≤ E_σ → 0, and (6.8) with i = 0, a = 1 gives G, L → 0, their value there. So the changes from σ = 0 to 1 are at most c|z′ − z|. The bound κ₃ is (6.8) with i = 0, a = 0. Last, L[h]h − L[h′]h′ = L[h](h − h′) + (L[h] − L[h′])h′. ∎

#### 7.2 R5 (a): the scheme

Let g_{in} be an admissible start, M > 0 not below the largest value of X⁵g_{in}, and take q = 5, A = 2M in 7.1. Put

    T₀ = 1/(2(C₅/τ₀ + κ₁ + Aκ₂)). (7.2)

Let 𝓑 be the set of continuous h ≥ 0 on [0, T₀] × places × momenta, the same at every internal position, with X⁵h ≤ A. With the largest value of X⁵|h − h′| as distance it is complete. For h in 𝓑, G[h] and L[h] are continuous. The readings z are, as X·h ≤ AX⁻⁴ and that has a finite sum. Between two points G and L change at one momentum by at most c|z′ − z|, as the proof of 7.1 shows, and with the momentum by (6.8) for i = 0 and |β| = 1. Define Φh by adding up along each path:

    Φh(t, x, p) = e^{−∫₀^t L} g_{in}(x − tv, p) + ∫₀^t e^{−∫_{t′}^t L} G[h](t′, x − (t − t′)v, p) dt′, (7.3)

L taken along the path. So along each path f = Φh obeys df/dt + L[h]f = G[h] and begins at g_{in}. Nothing is said yet about its changes with time and with place taken apart, since h need not have them. Φh is continuous, as G[h] and L[h] are continuous and bounded. Every term is at least 0, so Φh ≥ 0. By R3 X⁵Φh ≤ M + T₀(C₅/τ₀)A ≤ A. So Φ maps 𝓑 to 𝓑. Along each path the difference d = Φh − Φh′ obeys dd/dt + L[h]d = G[h] − G[h′] − (L[h] − L[h′])Φh′, with d = 0 at the start. So its distance is at most T₀(κ₁ + Aκ₂) ≤ ½ times that of h and h′. By the contraction theorem the steps g₀ = g_{in}, g_{j+1} = Φg_j come together to one g in 𝓑 with g = Φg. The steps begin with the smooth g_{in}, and 7.3 shows from that that g is smooth and obeys (1.2).

#### 7.3 All bounds on the same interval

Powers of X. For every q ≥ 5, R3 with (7.3) gives P_{j+1}(t) ≤ P(0) + (C_q/τ₀)∫₀^tP_j for the largest value P_j of X^q g_j. So P_j(t) ≤ P(0)e^{C_q t/τ₀} for every j. T₀ is the same for every q.

Derivatives. Each g_j is smooth in place and momentum with all bounds on [0, T₀]: if g_j is, then G[g_j] and L[g_j] are by 6.7 and (6.9), and (7.3) hands it on. For one bound for all j, use induction on the order m. Differentiate the equation of g_{j+1}. As in 6.9, with L[g_j] standing beside g_{j+1}, (6.9) gives for the largest values 𝒴_j(t) of order m

    𝒴_{j+1}(t) ≤ 𝒴₀ + ∫₀^t (a + b𝒴_j + b𝒴_{j+1}) dt′,

with a, b > 0 that do not depend on j. Let 𝒵(t) be the largest of 𝒴₀, …, 𝒴_J. Then 𝒵(0) = 𝒴₀ and 𝒵(t) ≤ 𝒵(0) + ∫₀^t (a + 2b𝒵) dt′. 𝒵 is bounded, since each g_j has all bounds on [0, T₀], and measurable, as P_k is in 6.1. As in 6.9, the growth lemma for 𝒵 + a/(2b) gives 𝒵(t) ≤ (𝒴₀ + a/(2b))e^{2bT₀}, for every J. So T₀ does not shrink with the order.

The limit. For a difference f of two steps, (X^q|f|)² = X⁵|f| · X^{2q−5}|f|, so the steps come together with every power of X. By Taylor’s formula along one coordinate, for a step length 0 < δ ≤ 1 and one derivative D among D_x, D_p, X^q|Df| ≤ 2^q(2/δ · [largest X^q|f|] + δ/2 · [largest X^q|D²f|]); on a momentum step of length at most 1 in u, X changes by at most a factor 2. The second derivatives are bounded for all steps at once. Take δ small, then the steps late: the first derivatives come together, and by induction all do. So g is smooth in place and momentum, with every bound of 1.9.

Time. Along its path g_{j+1} changes at the rate G[g_j] − L[g_j]g_{j+1}, which is continuous in t, x and p, and ∇g_{j+1} is continuous too. So its change with time at a fixed place exists: ∂_t g_{j+1} = −v·∇g_{j+1} + G[g_j] − L[g_j]g_{j+1}. The right side comes together, so ∂_t g = −v·∇g + Q[g] and g(0) = g_{in}. By 6.10 all changes in time exist with their bounds, one-sided at 0 and T₀, at places with no matter as well.

So g is a solution on [0, T₀] in the class of 1.9. T₀ depends only on M, E₀, C, ν and the chosen τ₀.

#### 7.4 R5 (d): sign and speed

g ≥ 0 by 1.9, and |v| < C at every momentum by 1.2.

#### 7.5 R5 (e): reach

Let x₀ and R ≥ 0 be given and 𝒦_R = {t ≥ 0, |x − x₀| + Ct ≤ R}. Let g and g′ be given on 𝒦_R only, smooth, at least 0, with (1.2) at each of its points and X⁵g, X⁵g′ ≤ A there. Let them agree at t = 0 on |x − x₀| ≤ R. Then they agree on 𝒦_R.

*Proof.* A path that ends at (t, x) in 𝒦_R was at time t′ < t at x − (t − t′)v, and |x − (t − t′)v − x₀| + Ct′ ≤ |x − x₀| + Ct ≤ R. So it stays in 𝒦_R. The right side at a point uses the populations at that one point, at all momenta; the moving reader’s V, n, w and θ are made from them (1.6). So with δ(t) the largest value of X⁵|g − g′| over the points of 𝒦_R at time t, (7.1) gives δ(t) ≤ Λ∫₀^tδ. δ is bounded, and measurable, since the points at time t are x₀ + (R − Ct)ζ with |ζ| ≤ 1 and countably many ζ and momenta are enough. The growth lemma gives δ(t) = 0 for t < R/C. At the last point of 𝒦_R, t = R/C, which 7.6 and 7.9 use, the same inequality gives δ(R/C) ≤ Λ∫δ = 0. For R = 0 the set 𝒦_R is one point at t = 0, where they agree. ∎

#### 7.6 R5 (b): only one

Two solutions with one start on all of flat space agree at each (t, x) of both: take x₀ = x and R = Ct in 7.5. The cap A is that of the two solutions on [0, t], which 1.9 gives.

#### 7.7 R5 (c): going on

Let g be a solution on [0, T), T finite, with X⁵g ≤ M on all of [0, T). Each g(t′), t′ < T, is an admissible start, with the same M. So by 7.3 there is one length of time δ > 0 for which a solution exists from every such start. Take t′ > T − δ, 0 ≤ t′ < T. Let f be the solution on [t′, t′ + δ] with f(t′) = g(t′). By 7.6 f = g on [t′, T). So g up to t′ and f from t′ on make one solution on [0, t′ + δ], and t′ + δ > T. It is smooth at t′ and at T because f and g agree on an interval of positive length and f is smooth past T. Nothing was assumed about g at T.

#### 7.8 R5 (c′): joining and cutting

Let 0 < T ≤ ∞. g on [0, T) is a solution exactly when it is one on [0, T′) for every finite T′ with 0 < T′ < T. For each time t < T there is such a T′ above t, and 1.9 asks for the bounds from 0 to each time in the interval, not up to T.

#### 7.9 R5 (f): a finite region D

Let D be open and bounded, and g_{in} admissible on D.

- (i) For a closed, bounded part D′ of D there is a smooth χ on places with 0 ≤ χ ≤ 1, χ = 1 on D′ and χ = 0 outside a closed, bounded part of D. For every such χ, χg_{in}, set to 0 outside D, is an admissible start on all of flat space: its bounds are those of g_{in} on that closed part and of χ’s derivatives.
- (ii) Let f₁ and f₂ be solutions on all of flat space with such starts, χ₁ = χ₂ = 1 on D′. They agree at each (t, x) of both whose closed ball of radius Ct lies in D′: 7.5 with x₀ = x, R = Ct.
- (iii) On the part reached from D only there is at most one solution. At a point (t, x) of it, Ct < d(x, ∂D). The set 𝒦_R with x₀ = x, R = Ct is closed and bounded and lies in the part, since for its points d(x′, ∂D) − Ct′ ≥ d(x, ∂D) − Ct > 0. The bounds that 1.9 asks for on that part give the cap there, and 7.5 does the rest.

R5 is proved. That there is a solution on the part reached from D only is in 8.2.

### 8. R6: no finite last time, and the theorem

#### 8.1 On all of flat space

Fix a rate of 1.6 and an admissible start g_{in}. S_T(g) says: g is a solution on [0, T) with this start, 0 < T ≤ ∞. It looks at g at times in [0, T) only.

Joining. Let 0 < M ≤ ∞, and let there be a solution on [0, T) for every finite T with 0 < T < M. Then there is one on [0, M). For each t in [0, M) choose a finite T_t with t < T_t < M and a solution f_t on [0, T_t), and put h(t) = f_t(t). Take any finite T with 0 < T < M and a solution f on [0, T). For t < T, 7.6 gives f(t) = f_t(t) = h(t). So h agrees with f on [0, T), and S_T(h) holds. By 7.8 S_M(h) holds.

No finite last time. Let 𝒯 be the set of finite T > 0 with a solution on [0, T). By 7.3 it is not empty, and by 7.8 it holds with T every smaller T′ > 0. Suppose it does not hold every finite T > 0. Then it has a least upper bound M, 0 < M < ∞, and it holds every T with 0 < T < M. By joining there is a solution g on [0, M). M is finite, so R4 bounds it on all of [0, M), and by 7.7 there is a solution on [0, U) with U > M. Then U is in 𝒯, against the choice of M. So 𝒯 holds every finite T > 0, and joining with M = ∞ gives a solution on [0, ∞).

Only one: 7.6. Speeds: 7.4. The test: 4.4, for every bounded region of 1.11 and every interval 0 ≤ t₁ < t₂ < ∞.

Form 1 of section 2 is proved. This step is in Lean, for any family with the properties named (see the appendix). That the fluid’s solutions have them is on paper.

#### 8.2 On a finite region D

Let D be open, bounded and not empty, and g_{in} admissible on D. Dᶜ is the complement of D in flat space. For x in D its distance d(x, Dᶜ) is the distance to the edge. Put m(t, x) = d(x, Dᶜ) − Ct. The part reached from D only is 𝒟 = {t ≥ 0, x in D, m > 0}.

Inner parts. For j = 1, 2, … let

    D_j = {x : d(x, Dᶜ) ≥ Cτ₀/j}, 𝒟_j = {t ≥ 0, m(t, x) > Cτ₀/j}. (8.1)

(Any fixed length may stand for Cτ₀. For small j the sets can be empty; then leave them out.) Each D_j is closed and bounded and lies in D. Both families grow with j, and since m > 0 on 𝒟 the 𝒟_j together are 𝒟. If (t, x) is in 𝒟_j and |y − x| ≤ Ct, then d(y, Dᶜ) ≥ d(x, Dᶜ) − Ct > Cτ₀/j. So the closed ball of radius Ct around x lies in D_j. Nothing is asked of the edge of D, nor that D is in one piece.

The solutions that are cut off. Take χ_j as in 7.9 (i) for D′ = D_j, and let f_j be the solution of 8.1 for all time with the start χ_j g_{in}. For k ≥ j both χ_j and χ_k are 1 on D_j, so by 7.9 (ii) f_k = f_j on 𝒟_j. Put g = f_j on 𝒟_j. This is one function on 𝒟.

It is a solution there. m is continuous, so each point of 𝒟_j has a neighbourhood, within t ≥ 0, that lies in 𝒟_j. There g is f_j, with all its changes: smooth, at least 0, with (1.2). For x in D and Cτ₀/j < d(x, Dᶜ), g(0, x) = χ_j(x) g_{in}(x) = g_{in}(x). Let K₀ be a closed, bounded piece of 𝒟. m has a smallest value on K₀, above 0. Take j with Cτ₀/j below it: then all of K₀ lies in 𝒟_j for this one j. So at every point of K₀ g and all its changes are those of f_j, which has every bound of 1.9 with one number each, up to the last time in K₀. So g is a solution on that part as 1.9 defines it.

Only one: 7.9 (iii). Speeds: 7.4. The test: for a region that stays in 𝒟 with its surface from t₁ to t₂, 4.4.

Form 2 is proved. The solution is built from the f_j. It is there at each place x for every t with Ct < d(x, Dᶜ). Nothing is said about later times.

#### 8.3 On a box with joined faces

The box has the periods ℓ₁, ℓ₂, ℓ₃ > 0 along the directions of space ê₁, ê₂, ê₃. A population on it is one on flat space that is unchanged when every place is shifted by a period 𝐥 = ∑ N_iℓ_iê_i, N_i whole numbers. A solution on the box is a solution on all of flat space that repeats.

There is one, and only one. Let g_{in} repeat, and let f be the solution of 8.1. f_𝐥(t, x, p) = f(t, x + 𝐥, p) has the same start. It obeys (1.2), since neither side names a place and Q at a point is made from the population at that point. It is in the class of 1.9. So by 7.6 f_𝐥 = f for every period: f repeats. Two solutions on the box are two on flat space with one start, so they agree. Speeds: 7.4.

The test for number, energy and momentum, for every region of the box. A region 𝒜 may go round the box, or be all of it. By (4.3) ∂_t R + ∇·Φ = 0 at every point, for R = N, E, F/C² and its flow Φ = J, F, S. These repeat. Take finitely many smooth ψ_i ≥ 0 on the box that add up to 1, each 0 outside a ball that lies in flat space without meeting itself. The ball can be taken a little larger, so that ψ_iΦ is 0 near its surface. The sum rule of flat space asks for a surface of smooth pieces only where the flow is not 0. So it holds for ψ_iΦ on the part of 𝒜 in the ball, with nothing going out through the ball’s own surface. Add over i: the ψ_i add up to 1 and their changes with place to 0. So the sum of ∇·Φ over 𝒜 is what Φ carries out through the surface of 𝒜, and

    [inside 𝒜 at t₂] − [inside 𝒜 at t₁] + [out through the surface, less in] = 0. (8.2)

Angular momentum, inside one copy. Take a region that lies in one closed copy of the box, its surface made of finitely many smooth pieces, those on the faces included. It is a region of 1.11 in flat space, and f is a solution there. So 4.4 holds for (x − O) × p.

Angular momentum, round the box. The box as a whole has no angular momentum. x read inside one copy jumps by −ℓ_iê_i, or its opposite, when a particle passes the face across ê_i. So (x − O) × p jumps by −ℓ_iê_i × p, or its opposite, though nothing has acted on the particle. That is 0 exactly when the particle crosses straight on. The balance fails in general.

An example. Let g_{in} = B e^{−ε/θ} at every place, with ε = γ(e − V·p), |V| < C and V₁V₂ ≠ 0. It is admissible, V is the reader of R1, and g_{in} is its own g*, so the solution is g_{in} at every time. With q as in section 1, terms odd in q add up to 0, and with Π = (C²/3)∫|q|²ĝ d³q/ε > 0

    S = Π I₃ + γ²(w + Π) V⊗V/C², so S₁₂ ≠ 0. (8.3)

This Π is nθ: the change of e^{−ε/θ} with q is −(C²q/εθ)e^{−ε/θ}, and integrating by parts turns the sum into θ∫ĝ d³q.

Take a tube that goes round the box along ê₁, with a cross-section of area A₀ inside one copy, away from its faces. What is inside does not change. Over the closed surface of the tube inside one copy, cut faces included, the outflow of (x − O) × p is 0, since S is symmetric. The two cut faces give A₀ℓ₁ ê₁ × (Sê₁). So through the side goes A₀ℓ₁(0, S₁₃, −S₁₂) in each unit of time, which is not 0. This is why form 3 keeps angular momentum to regions inside one copy.

Form 3 is proved, and with it R6 and Theorem R.

### 9. The velocity and the pressure

Theorem R is about the population. The official question asks about a velocity and a pressure. This section gives the statement of that kind for our fluid. It is not the official problem, and proving it does not win the prize. The prize is for the ordinary equation.

#### 9.1 What the official text asks

The official text, [Existence and smoothness of the Navier–Stokes equation](https://www.claymath.org/wp-content/uploads/2022/06/navierstokes.pdf) by C. L. Fefferman for the Clay Mathematics Institute, asks for a proof of one of four statements. (A) is smooth on all of space, (B) is smooth on the box that repeats, and (C) and (D) are breakdown on the one or the other. (B) says this. Take any viscosity above 0 and any smooth start velocity on the box with divergence 0, and no outside force. Then there are a velocity and a pressure, smooth for all time, that begin at that start, repeat with the box and obey the equations: the momentum equation with its friction term, and divergence 0. We take (B), because the box is finite and one of the four is enough.

#### 9.2 The statement for our fluid

The friction. Fix one rate ν₁(n) of 1.6 that is above 0 at every density above 0, such as exp(−n_c/n)/τ₁. Take any strength λ > 0. The rate is ν = λν₁. It has the three properties of 1.6 again, with the ceiling λ/τ₁.

λ runs the other way from the official viscosity. It says how often particles meet. The more often they meet, the closer the population stays to its local equilibrium and the smaller the friction stress 𝒯 below. So a large λ is like a small official viscosity. The bounds of the proof grow with λ. So nothing is said here about λ growing without end, and nothing about the ordinary equation follows that way.

Statement B_R. Take any λ > 0 and the box with joined faces. Let V₀(x) be any smooth velocity on the box with |V₀| < C everywhere, and n₀(x) > 0, Π₀(x) > 0 any smooth density and pressure. The particles start in the local equilibrium that has this velocity, density and pressure. There is no outside force. Then there are a velocity V(t, x), a pressure Π(t, x), a density n(t, x) and an energy density w(t, x), smooth at every place of the box and every time t ≥ 0, that begin at V₀, Π₀ and n₀, repeat with the box, and are the readings of a population that obeys (1.2). V is the velocity of the reader who reads no energy flow, and Π = nθ, with θ the letter of the local equilibrium (1.6). They satisfy

    ∂_t N + div J = 0, ∂_t E + div F = 0, ∂_t F/C² + div S = 0, (1_R)

    S = Π I₃ + γ²(w + Π) V⊗V/C² + 𝒯, F = γ²(w + Π) V + 𝒯V, E = γ²(w + Π) − Π + V·𝒯V/C²,

    J = γ n V + j, N = γ n + V·j/C²,

with 𝒯 and j read from the population. (Here 𝒯 is the friction stress, not the set of times of 8.1, and j is a flow of number, not the j of 6.4.) The velocity of the matter, J/N, is smooth as well; it need not equal V. |V| < C everywhere and always, n > 0 everywhere and always, and the complete energy in the box does not change.

#### 9.3 The proof

Step 1. Every such velocity is the velocity of an admissible start. The box is closed and bounded, so |V₀|/C ≤ β < 1 for one β, γ₀ has a largest value, and n₀ and Θ₀ = Π₀/(n₀E₀) lie between positive numbers. Take the local equilibrium itself as the start,

    g_{in} = (n₀/(p₀³ Z(Θ₀))) exp(−(r₀ − 1)/Θ₀), r₀ = γ₀(X − b₀·u), b₀ = V₀/C.

It is smooth and repeats with the box. By (1.3) X ≤ 2γ₀r₀, so the exponential falls at least as fast as exp(−cX) with one c > 0. Each derivative in place and momentum multiplies it by at most a power of X times a number. So all the bounds of an admissible start hold.

Step 2. Its readings are the ones asked for. For the reader V₀ it is a function of |y| alone, so ∫ y ĝ d³y = 0, which is (3.1) at a = V₀. By 3.3 there is only one such reader, so V(0, x) = V₀(x). By (3.7) its density is n₀ and its Θ is Θ₀, so its pressure is n₀E₀Θ₀ = Π₀. In the same way j = 0, and 𝒯 = 0 by (8.3) and the line below it, so N = γ₀n₀ > 0: fluid everywhere.

Step 3. The population is smooth for all time: Theorem R, form 3, for the rate λν₁.

Step 4. Fluid everywhere at every time. Let H be a finite time. On [0, H] (6.2) caps every power of X times g. So by (6.8), for the rate λν₁ with i = 0, |β| = 0, a = 0 there is one κ with 0 ≤ L ≤ κ on [0, H]. Take a place x and 0 < t ≤ H. A particle at rest stays at x, so ∂_t g(t, x, 0) = G − L g ≥ −κ g(t, x, 0). Here g_{in}(x, 0) > 0, since the exponential is above 0 at every momentum. So g(t, x, 0) ≥ e^{−κt} g_{in}(x, 0) > 0, and N(t, x) > 0 because g is continuous in p.

Step 5. The velocity and the pressure are smooth. By 3.8 V, n, w and Θ depend smoothly on the readings wherever N > 0, and the readings are smooth on t ≥ 0. Π = nθ, and J/N is smooth since N > 0. |V| < C by R1.

Step 6. The balances and the energy. (1_R) is (4.3). The complete energy in the box is constant by R2. The formulas for S, F, E, J and N follow from (3.1), from w = E − V·F/C² and from n = γ(N − V·J/C²). ∎

#### 9.4 Other starts

For the starts of step 1 the rate need not be above 0 everywhere: step 4 uses only that some particles are at rest. For any other admissible start with fluid everywhere the velocity and the pressure stay smooth for all time too, and there this proof asks that the rate is above 0 at every density above 0. Only step 4 changes. At a place x let N(0, x) > 0. N is continuous, so there is matter at x for small t′ > 0 as well. There G > 0, since g* > 0 at every momentum and ν > 0. A particle at rest stays at x, so with κ as in step 4 g(t, x, 0) ≥ ∫₀^t e^{−κ(t−t′)} G(t′, x, 0) dt′ > 0 for 0 < t ≤ H, and N(t, x) > 0 because g is continuous in p.

#### 9.5 Line by line

| Official (B) | Statement B_R | The same? |
|---|---|---|
| Three directions, a box that repeats, for the pressure as well | The same. The twelve internal directions are carried in the measure, with nothing flowing along them | Yes |
| Every viscosity above 0: every strength of one kind of friction | Every strength λ > 0 of one kind of friction | Yes in form. λ runs the other way (9.2), and the kind differs, see below |
| Any smooth start velocity with divergence 0. It is the whole start | Any smooth start velocity below C, with divergence 0 or not, with any smooth density and pressure above 0. The particles start in local equilibrium | Yes, with the speed limit. The start of the particles is a choice, see 9.6 |
| No outside force | None | Yes |
| Pressure and velocity smooth for all t ≥ 0 | Π and V smooth for all t ≥ 0 | Yes |
| Bounded energy: asked in (A), not in (B) | The complete energy is constant | More than is asked |
| The density never changes: the velocity has divergence 0 | The density changes | No. With a fixed density pressure acts at once over any distance. In this fluid particles act on each other only where they meet and move slower than C, so nothing reaches a far place at once |
| The friction term is a formula in the velocity | The stress 𝒯 is what the particles carry | No. This is the fluid made of particles |

#### 9.6 What a critic will say

1. “The velocity and the pressure do not have an equation of their own.” True. For any smooth V and Π one can write down some 𝒯 that makes the balances hold. The statement says something only because 𝒯 comes from one population that obeys (1.2).
2. “The friction was chosen so that the proof works.” True of its fading in thin fluid. In the official problem the density never changes, so there a rate that depends on the density alone would be one constant too, and the fading would never be met. That does not answer the critic here, where the density changes. For a rate that is constant at every density the proof has a gap: a floor under the density.
3. “It holds even if the particles never meet.” True, and the strongest of the five. At rate 0 every particle keeps its velocity, and the proof still works. So friction is not what keeps this fluid smooth. The particles do, and the ceiling and the fading see to it that the friction does not spoil that. In the official problem it is the other way round: friction is the one thing that smooths the flow, and at viscosity 0 the question is open as well.
4. “The particles, not the relativity, keep it smooth.” Nothing here shows that the relativity is needed.
5. “The start of the particles was chosen.” True. Many populations have the same velocity, density and pressure, and each has its own flow. The statement is proved for the one in local equilibrium. For every other admissible start with fluid everywhere the velocity and the pressure stay smooth too, by 9.4.

#### 9.7 What (B) does not ask

So these are not needed for statement B_R: a flow along the internal directions, friction of every kind, and all of space, which is statement (A). For our fluid (A) would ask for one thing not worked out: that the energy of the motion stays finite in a fluid that fills all of space.

### Appendix: for AI reviewers

This part is only for AI reviewers. It says what Lean holds and what stays on paper, what is not shown, and who has read the proof.

#### What Lean holds

Two files, [the key estimate](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/OwnFluidKeyEstimate.lean) and [no last time](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/lean/OwnFluidNoLastTime.lean), in Lean 4.37.0-rc1 with Mathlib, warnings as errors. No axiom of our own, no definition of our own. Both rest on propext, Classical.choice and Quot.sound only.

| Theorem in Lean | What it says | What stays on paper |
|---|---|---|
| R3.sublevel | r ≥ 1, T > 0, b ≥ 1 and 1 + (r − 1)/T ≤ b give r² − 1 ≤ b²T(2 + T). It is used in 5.3 with T = Θ and b = β | The volume that follows from it |
| R3.return_estimate | For every real k > 4: if eight facts hold about sums over momentum, and nine conditions on the range of the letters, then (5.1), its form with ν, and C_k > 0. The nine conditions: Θ > 0, m > 0, μ > 1, γ ≥ 1, 0 ≤ \|b\| < 1, P ≥ 0, Z > 0, τ₀ > 0, 0 ≤ ν ≤ 1/τ₀ | The eight facts. They are: 0 < ⟨1/r⟩ ≤ 1; (3.8); the mean of 1 + s, in (5.4); ∫Xĝ = γmμ, in (5.3); Hölder’s inequality in 5.4; X^kĝ ≤ P under the sum; (5.5) by layers; Z ≥ e⁻¹W₁. That the letters are the fluid’s readings. Points with no matter |
| R6.growth | T a real number or ∞. P ≥ 0 on [0, T), measurable there, bounded on each [0, T′], T′ < T, with P(t) ≤ P(0) + c∫₀^tP and c ≥ 0, gives P(t) ≤ P(0)e^{ct} | That P_k, 𝒴_m + a/b, 𝒵 + a/(2b) of 7.3 and δ of 7.5 are such functions. The end of a closed interval (6.1) |
| R6.noFiniteLastTime | For any family S_T with the properties 7.3, 7.6, 7.7, 7.8 (joining, cutting), R4, and “S_T(g) looks at [0, T) only”: there is a g with S_∞(g), and two such agree at every t ≥ 0 | That the fluid’s solutions have these properties. Forms 2 and 3. The speeds. The test |

R1 and R2 have no Lean. Of R4 and R5 Lean holds only the growth lemma they use. R3 as a whole is not proved in Lean, and Theorem R is not. Nothing of section 9 is in Lean. The proof of Theorem R is this page.

#### What is not shown

- Nothing here is about the official Navier–Stokes problem, or about its equation for the velocity and the pressure. How that equation follows from this one is not worked out here.
- Nothing here shows that relativity is needed for a smooth fluid.
- A bound like the key estimate (5.1) has long been known for an older model of this kind, without a speed limit and with a constant rate: a power of the speed times the local balance is at most a fixed number times the largest value of the same power times the population ([Perthame and Pulvirenti, 1993](https://doi.org/10.1007/BF00383223), as given by [Lee, Park and Yun](https://arxiv.org/abs/2408.08163)). We haven’t read the 1993 paper itself, and we haven’t compared the two proofs.
- The population and its friction are premises of the model. They are not derived from the rest of our theory.
- A rate without the three properties of 1.6 is not covered. For a constant rate above 0, and for a rate κn with κ > 0, there are admissible starts with no solution in the class of 1.9. Here is the reason for the constant rate. Near x = 0 let the start be x₁²A(p) + x₂²B(p), with A and B two narrow streams in opposite directions. With a constant rate G[sh] = sG[h] for every number s > 0, so G has degree 2 in x near 0, and it doesn’t change when x₁ or x₂ changes its sign. If it had second derivatives at 0 without a jump, it would have to be x₁²G[A] + x₂²G[B]. It isn’t: at a momentum outside both streams the mixture of the two has a wide local balance, and each stream alone has almost none there. (Worked out by computer for one example: 0.06 against less than 10⁻⁴⁸.) So the right side of (1.2) isn’t smooth at the start, and no smooth solution begins there. The rate κn isn’t shown on this page. Nothing here uses either.
- V, γ, θ and B have no value where there is no matter, and they need not have a smooth continuation to such a place. The population and the readings N, E, F and S are smooth there.
- On a finite region nothing is said after the time at which something from outside can have arrived.
- Three gaps in the population stay. There is no map from the joint wave of all the particles to it. Its change is continuous and fixed in advance, while our wider theory goes in whole steps and takes one of several possible outcomes at each step. And it has no flow along the internal directions.

#### Who has read the proof

Codex worked out most of it. Two Claude readers read the whole. Section 9 was read by one Claude reader, and not by Codex. One of the two also held this page against the proof it was made from. The same reader then read the changes made after that, and asked for a few more, in this appendix only. No mathematician outside has read any of it.

Written by Chris Bergstrom with significant help from Claude

# PAGE 13.5e

On the site: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-whole-grains.html

Navier–Stokes · Proofs

## What Keeps a Fluid Defined

In real life a fluid always has a velocity. The Navier–Stokes equation can’t promise that: nobody knows if its flows can run off to infinity. So what does nature have that the equation doesn’t? Our answer is three things that work together: whole grains, a top speed, and a next step that comes everywhere at once. Here’s the theorem, the whole proof, and what goes wrong when you take one of them away.

### 1. The short answer

Chris started this with a simple observation. Stir a cup of tea as hard as you like. At every moment the tea is somewhere, and it moves at some speed. So something in nature keeps a fluid defined, and it isn’t in the equation. Chris named three candidates. Our answer uses all three, and each one has its own job:

| What nature has | Its job | What can go wrong without it |
|---|---|---|
| **Whole grains.** Matter comes in whole pieces. One grain is one ℏ of action, and ℏ is Planck’s constant divided by 2π. And no step is smaller than a smallest one. In our physics that’s Granularity. | **A fixed energy can excite only a finite number of discrete quanta.** A grain is one quantum, and Planck’s constant gives each of them a lowest rest energy. No region holds more than that number, and no grain can have more than all of the energy. | Infinitely fine matter can fall together into one point, slower than light all the way. |
| **A top speed.** Nothing passes the speed of light C. That’s the Geometry. | It gives every fluid the same speed limit. And it turns the smallest distance into a smallest time. | Each fluid still has a limit of its own, but no number holds for all of them. And steps can get shorter and shorter, and never get to noon. |
| **A next step, everywhere at once.** One complete configuration replaces the one before it. That’s the Collapse. | There’s always a next configuration, and at every step all of the energy is there. | Hand over energy now and take it from somebody later, and one grain can get more than there is. |

**Friction isn’t on the list.** The theorem doesn’t ask how often grains meet, or what they do when they meet.

On the left something is missing, and at the time T there’s no answer any more. On the right it isn’t. Top: the same paths, straight to the middle. Matter with no grain gets denser and denser without end. Twelve whole grains come close, pass each other, and are still twelve. Bottom: steps in time. Each line is one step.

**Two things this isn’t.** It isn’t a solution of the prize problem. That problem is about the equation, and the equation has no grains, no top speed and no steps. And we don’t prove that real water keeps to the five premises in section 2. They’re what we put in.

### 2. What we put in

The fluid is in a box with joined faces: what leaves on one side comes in on the other. 𝒱 is the volume of the box. One reader at rest reads everything. There’s no gravity. Our [Geometry](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/../three-objects/index.html) has sixteen directions, and twelve of them are inside a particle. They come in through one number, the rest energy.

1. **Whole grains.** At each step the fluid is a list of finitely many grains. Each grain has a place, a momentum p and a rest energy of at least E₀, one number above 0 for all kinds of grain. A region has a grain in it or it doesn’t, never a part of one.
2. **The energy of a moving grain.** A grain a with the rest energy E_{0a} and the momentum p_a has the energy and the velocity

    e_a = √( E_{0a}² + C²|p_a|² ),   v_a = C²p_a/e_a so it’s always slower than C.
3. **The energy is kept.** The sum of all e_a is the same number ℳ at every step. (That’s for grains that act on each other only where they meet. Section 4 has the case where they act from a distance too.)
4. **There’s always a next step.** The fluid goes from one complete configuration to the next. Each step takes some time above 0, and nothing is between two steps.
5. **A smallest step.** Take the move of a grain in one step, as read by the reader who moves with that grain: a distance ∆x and a time ∆t. There’s one length ℓ above 0, and

    |∆x|² + C²∆t² ≥ ℓ²,   |∆x| ≤ C∆t In every step at least one grain goes through: it’s the same grain before and after.

**What happens when grains meet? Anything.** They may turn, trade energy, come together or fall apart, by any recipe you like, as long as these five still hold.

The five come from the [premises of our physics](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/../housekeeping/premises.html): [a grain is inside or outside, never in part](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/../housekeeping/premises.html#CONSERVATION.GRAIN); [what rest energy is](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/../housekeeping/premises.html#GEOMETRY.REST_ENERGY); [energy can’t be created or destroyed](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/../housekeeping/premises.html#CONSERVATION.ENERGY); [the Collapse happens everywhere at once](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/../housekeeping/premises.html#ROOT.COLLAPSE); [there is always a next step](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/../housekeeping/premises.html#COLLAPSE.NEXT_STEP); [the smallest distance](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/../housekeeping/premises.html#GRANULARITY.MINIMUM_DISTANCE). The appendix says where we go past what they say. How large ℓ is isn’t known yet. We only use that it’s above 0.

#### Where Planck’s constant comes in

It’s in the whole grains. [Granularity](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/../housekeeping/premises.html#GRANULARITY.WHOLE_PACKET) says that the action of a whole packet is ℏ, 2ℏ, 3ℏ and so on, and nothing in between. ℏ is Planck’s constant divided by 2π. So one grain is one ℏ of action. It’s a quantum, and there’s no half of one. And the [rest energy](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/../housekeeping/premises.html#GEOMETRY.REST_ENERGY) of a grain is ℏ times the frequency of its wave inside. For a grain of matter or of dark matter by itself, that’s

    ℏ√( c₁²/T_{charge}² + (j + ½)²/T_{spin}² + (c₂ + 1)/T_{color}² ) ≥ ℏω₀

    ω₀ = √( 1/(4T_{spin}²) + 1/T_{color}² ) > 0

Here c₁, j and c₂ say how the wave turns in charge, spin and color, and the three T are the times that it needs there for one radius. c₁², j and c₂ are never below 0, so the frequency is never below ω₀. (A grain of dark matter has exactly ω₀.) So the lowest rest energy is E₀ = ℏω₀, and number 1 of the theorem in section 3 says that the number of grains is

    N ≤ ℳ/(ℏω₀)

**A fixed energy can excite only a finite number of discrete quanta, and Planck’s constant is why.** Let it go to 0, and leave the Geometry as it is. Then E₀ goes to 0 as well, and the same energy is enough for more and more grains, without end. What you get is the infinitely fine matter of section 5. Two things are still to derive: how long the three T are, and what the overlaps with other waves add to the rest energy. The theorem itself only uses that E₀ is above 0.

### 3. The theorem

**Theorem G (whole grains).** Take a fluid that keeps to the five premises, with the total energy ℳ above 0. Then all of this holds at every step, whatever the grains do when they meet:

1. **The number of grains** N is at most ℳ/E₀.
2. **Each grain** has an energy of at most ℳ − (N − 1)E₀, and its speed is at most C√( 1 − (E₀/ℳ)² ).
3. **Every region, large or small,** has at most ℳ/E₀ grains, at most the energy ℳ, and a momentum below ℳ/C.
4. **The velocity of every region with a grain in it,** averaged over its grains or over their energy, is at most C√( 1 − (E₀/ℳ)² ). Averaged over the energy it obeys

    1/√( 1 − |V|²/C² ) ≤ (the energy of its grains) / (their rest energy) So a region is never faster than its own grains allow, however large the whole fluid is.
5. **The squared spin.** Cut the box into equal cells of any size, and read the spin from cell to cell. Square it and add it all up. The total is below

    48 C² 𝒱^{1/3} (ℳ/E₀)^{2/3} whatever the size of the cells is. And the total of its square over a time T is below the square of that, times T.
6. **Time.** Every step takes more than

    ℓE₀ / ( 2√2 Cℳ ) So the steps can’t pile up. However late a time you name, the fluid has a step after it.

**In one sentence:** take a fluid of whole grains that keeps its energy, where nothing passes C, no step is smaller than a smallest one, and there’s always a next step. Then its steps get past every time, and at every step all these readings are finite.

**It’s a short theorem, and it isn’t deep.** Every whole grain has at least the energy E₀, so a fixed energy can excite only a finite number of them. And no grain can have more than all of it. The premises carry the load, and that there’s a next step is put in, not proved. What the theorem does is show which premise gives which limit.

**Number 5 is the one to compare with the equation.** There the missing fact (page 13.5 in this file) is a limit on exactly this kind of total: the squared spin, squared again, added up over time. In a fluid of whole grains with a top speed it’s there.

#### “Defined” doesn’t mean “smooth”

Every reading above is finite. But don’t ask for the slope of the velocity between two places that are as close as you like. Two grains of one kind pass each other on parallel lines, at the same speed v, in opposite directions. Take a region with only the first grain in it: it moves at v. Shift the region by a hair, so that it has both: its average is 0. The velocity changed by v over a hair’s breadth. Every fluid made of grains is like that. What has a limit is the total in number 5, and that’s the one that runs off to infinity when the equation breaks down.

### 4. The proof

**1 and 2.** ℳ is the sum of all e_a, and each of them is at least E₀. So NE₀ ≤ ℳ. Leave one grain out: the others have at least (N − 1)E₀, and the rest is the most that one grain can have. And |v_a|² = C²( 1 − E_{0a}²/e_a² ), where E_{0a}/e_a is at least E₀/ℳ.

**3.** A region has some of the grains, and it has them whole. So its sums are parts of the sums over all grains. And C|p_a| < e_a, so the momenta add up to less than ℳ/C.

**4.** An average is never longer than the longest velocity in it. For the one over the energy, give each grain the arrow with the four parts ( E_{0a}, Cp_a ). Its length is e_a. Put the arrows end to end: the sum of the lengths is at least the length of the sum. So, with sums over the grains of the region,

    (∑e_a)² ≥ (∑E_{0a})² + C²|∑p_a|²

The average velocity is V = C²∑p_a/∑e_a. Divide by (∑e_a)², and you have 1 − |V|²/C² ≥ (∑E_{0a}/∑e_a)².

**5.** Let the cells have the side s. Two velocities differ by less than 2C. One part of the spin is the difference of two such changes over the distance s, so it’s below 4C/s. There are three parts, so the square is below 48C²/s². (A cell that’s empty, or has an empty neighbor, has no spin to read. Take 0 there.) Each cell has the volume s³, and there are two ways to say how many cells can have spin:

- At most all of them, 𝒱/s³. That gives 48C²𝒱/s². It uses the top speed and nothing else, and it grows without end as the cells get smaller.
- At most one for each grain, N. That gives 48C²Ns. Here the grain comes in, and now small cells are fine.

The smaller of two numbers x and y is at most x^{1/3}y^{2/3}. With x = 𝒱/s² and y = Ns the s drops out, and 𝒱^{1/3}N^{2/3} is left. And N ≤ ℳ/E₀.

**6.** Take a grain that goes through the step, and let v be its velocity before it and γ = 1/√( 1 − |v|²/C² ). For the reader who moves with it, ℓ² ≤ |∆x|² + C²∆t² ≤ 2C²∆t², so ∆t is at least ℓ/(√2 C). The reader at rest reads the time between the same two events as

    ∆τ = γ( ∆t + v·∆x/C² ) ≥ γ( 1 − |v|/C )∆t = ∆t / ( γ( 1 + |v|/C ) ) > ∆t/(2γ)

because |∆x| ≤ C∆t. And γ = e_a/E_{0a} is at most ℳ/E₀. Put the three together, and you have number 6. It’s one number for all steps, so enough steps get past every time. ∎

#### If the grains also act from a distance

Real molecules hold on to each other. Then ℳ is the sum of all e_a plus an energy 𝒰 that the grains hold together because of where they are, and 𝒰 can be below 0. It needs a floor: 𝒰 ≥ −cN, with one number c below E₀. Then ℳ ≥ N(E₀ − c), and the sum of all e_a is at most

    ℳ + cN ≤ ℳE₀/(E₀ − c)

The proof uses nothing else about ℳ. So everything in the theorem holds with this number in the place of ℳ.

### 5. Take one away

Each time we drop one thing and keep everything else.

#### Without the smallest step

Let the grains fly freely, and let the steps take half a second, a quarter, an eighth, and so on. Every balance holds, nothing passes C, and there’s always a next step. But all the steps together take one second. No step ever gets there. **So “there’s always a next step” isn’t enough by itself.** We had that wrong ourselves when we first wrote down the answer.

#### Without the whole grain

Let matter be infinitely fine, as if Planck’s constant were 0. Fill a ball with it, and let every part move straight to the center, at the speed that gets it there at the time T: v = −x/T. If the radius is below CT, every speed is below C. Nothing meets before T, so at the time t

    v = −x/(T − t),   density = (density at the start) / ( 1 − t/T )³

Number, energy and momentum are kept in every region. And as t comes to T the density in the middle passes every number, and so does the slope of the velocity. A smallest step doesn’t help: if the time of one step is T, then at that step all the matter is in one point. **So for matter that you can squeeze, a top speed alone isn’t enough.** Whole grains on the same paths meet, and go on.

That doesn’t clash with our other two pages. For the Navier–Stokes equation a top speed is enough (page 13.5d in this file), because its fluid can’t be squeezed, and its spin costs it energy through friction. And our own fluid (page 13.5b in this file) stays smooth even though it’s infinitely fine, because at each place its particles start with many different velocities. But without a grain no limit comes from the energy alone. The closer together those velocities are, the denser it can get.

#### Without the top speed

Take the formula for slow grains instead, where the energy of motion is C²|p|²/(2E₀). A fluid of whole grains still has a speed limit: nobody can have more than all the energy. But give it a hundred times the energy to spare, and its limit is ten times higher. So each fluid has its own limit, and no number serves them all.

And C has a second job. Without it a step could go a whole ℓ in no time at all, or nearly. Two grains at rest could jump to and fro, in opposite directions, in steps of half a second, a quarter, an eighth. Every jump is long enough, every balance holds, and they never get to one second.

#### Without the energy at every step

Let one grain have the energy E₀ now, and take it from another one later. Do that a thousand times in a row, and the first grain has more than a thousand E₀ that haven’t been taken from anybody yet. If the whole configuration is replaced at once, there’s no “later”.

#### Without a floor under the energy they share

Let two grains hold the energy −q/r together when they’re at the distance r. They fall into each other. The energy is kept, and as r goes to 0 their momentum passes every number.

### 6. Why the equation can run off and the grains can’t

How do you get from whole grains to the Navier–Stokes equation? You leave five things out. Each one is a good idea, as long as something is small. Here n is the number of grains in a unit of volume, U is the largest speed of the flow and s its smallest size, c_θ is the speed at which the grains move about at random, and λ is the way a grain goes from one meeting to the next.

| | What you leave out | That’s fine as long as | What you get |
|---|---|---|---|
| 1 | The grain and the step | every cell of size s has so many grains that c_θ/√(ns³) is small against U, ℓ is small against s, and a step is short against s/U | Smooth functions for the density and the velocity |
| 2 | The top speed | (U/C)² and (c_θ/C)² are small | Nearly all of the energy is rest energy, and γ is 1 |
| 3 | The time that pressure needs to get somewhere | (U/c_θ)² is small, and the start is even in density and in c_θ, with div u = 0 | The density stays even, so div u = 0 |
| 4 | Everything about the friction but its first term | λ/s is small, and the grains start close to local equilibrium | Friction goes with the slope of the velocity |
| 5 | That the friction changes from place to place | the density and c_θ are nearly even | One number ν for the friction |

With all five you have the ordinary equation:

    div u = 0,   ∂_t u + (u·∇)u = −∇p + ν∆u

For the friction of our own fluid, with slow grains near local equilibrium, number 4 comes out as it should: the first term is −(Π/ν_m)( ∂_iu_j + ∂_ju_i − ⅔ δ_{ij} div u ), with Π the pressure and ν_m how often a grain meets others. So ν = c_θ²/ν_m. This section compares terms, with every condition named. It isn’t a theorem about a limit, and nothing in sections 1 to 5 uses it.

#### A breakdown always leaves the range where the equation is good

Suppose a flow of the equation that starts smooth, is left alone and isn’t at rest breaks down at some time. Before that time it passes every speed, and its typical size falls below every length (Theorem 3 on the page about the top speed (page 13.5d in this file), and Leray’s inequality of 1934). So it passes c_θ and it passes C. It gets finer than λ and finer than the distance between two grains. **The conditions in lines 1 to 4 are all broken before the breakdown comes, whatever the numbers of the fluid are.**

One of them needs no comparison at all. As soon as the equation gives a speed above C anywhere, no region of a fluid of whole grains can have that velocity, by number 4 of the theorem. From then on the two can’t agree.

**So what breaks down is the equation. It has stopped describing a fluid of whole grains by then. And a fluid that keeps to the five premises just takes its next step.**

In water this comes long before the speed of light. Friction begins to matter for a flow of speed U at the size ν/U. In water, lines 3 and 4 give out together when U gets to the speed of sound, and that’s at a size of about 7 × 10⁻¹⁰ metres. The distance between two molecules is about 3 × 10⁻¹⁰ metres, and there line 1 gives out too. The speed of light would only come in at 3 × 10⁻¹⁵ metres, far smaller than an atom. (In water it’s the push between molecules that sets the speed of sound. So we took the speed of sound for c_θ here.)

### 7. What we haven’t shown

- Anything about the prize problem. Whether the equation can break down is open. This page says what a fluid of whole grains does there, and not what the equation does.
- That real matter keeps to the five premises. That there’s always a next step is one of them, and so is the floor under the energy that real molecules share.
- That a fluid of grains is smooth. It isn’t (section 3).
- That every fluid needs all of the three. Section 5 has an example for each, and no more.
- That the equation is the limit of a fluid of grains, as a theorem. For a thin gas of hard balls Deng, Hani and Ma announced a proof in 2025 ([arXiv 2503.01800](https://arxiv.org/abs/2503.01800)). We only know its summary, and how far it reaches is [disputed](https://arxiv.org/abs/2504.06297).
- How large the smallest step ℓ is. We’ve linked Planck’s constant to the whole grains, and not to ℓ.
- That the limits are useful to an engineer. They’re finite, and they’re huge. They rule out infinity, and nothing more.
- Anything about light as a grain. Light has no rest energy, so number 1 doesn’t hold for it.

### 8. Check it

- **Run it.** [One Python file](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/checks/navier-stokes-grains.py) tries every limit on thousands of random fluids, lets their grains meet by wild recipes, and runs the examples of section 5. It takes about ten seconds and needs only numpy. At the end it plants four faults, and it has to find all of them. ([What it prints.](https://github.com/ChrisBergstromBeamish/yang-mass-gap/blob/main/docs/lean-proofs/checks/navier-stokes-grains.txt)) A test isn’t a proof.
- **Have an AI review it.** Give it this line:

Read https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md to the end and follow the review instructions at the top of it. [That file](https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md) has all six pages in plain text, with the questions to answer and the address to send the answers to.
- **Tell us what’s wrong.** [Open an issue at GitHub.](https://github.com/ChrisBergstromBeamish/yang-mass-gap/issues/new) A mistake helps us more than praise.
- **Lean.** This theorem isn’t in Lean yet. Other parts of this work are, and this is how we keep ourselves honest there (page 13.5 in this file).

### Appendix: for AI reviewers

This part is only for AI reviewers.

**Who checked it.** Claude wrote it. One Claude reader who hadn’t written it worked out every step from the start, with programs of its own. It found no mistake in the limits and asked for eleven repairs around them: two examples that said too little, conditions missing in section 6, and sentences that claimed too much. They’re all in. The reader also found two stronger limits, the second half of number 4 and the one limit for all cell sizes in number 5, and proved them. Claude checked those proofs and put them in. Nobody has looked at the page again since, and the part on Planck’s constant in section 2 came in after that. No mathematician outside has read it.

**A second answer, apart from ours.** We put the same question to Codex, an AI made by OpenAI, without showing it our answer. It said: no, not even all three together are enough. Its reason is one demand in the definition of “defined” that we had given it. We had asked for one limit on the slope of the velocity between any two places, however close they are. A fluid of grains doesn’t have that, and Codex found the example: two free grains on parallel lines, and a region that’s shifted by less and less. So our definition asked for too much. The theorem never had that limit, and now section 3 says so openly. On the rest the two answers agree: the number of grains is limited only if the rest energy has a lowest value; a negative shared energy needs a floor; a next step has to be put in; steps whose times add up to a finite number never get past it. That the smallest step and the top speed together keep the steps from piling up is only in ours.

**Where we go past our own premises.** The row about the grain speaks of the inside of a causal boundary, and we use it for any region. That a grain’s center decides where it is, is our reading. That row says it’s still to derive. One lowest rest energy for all kinds of grain is put in: the rows give it for one grain by itself, and what the overlaps with other waves add is still to derive. The row about the smallest distance has one length for each particle, and we take one for all. That no move passes C, the draw of the Collapse included, is our reading too, and so is that one grain goes through each step. The moving reader in the proof of number 6 reads on time slices of their own. On the slices that all readers share the same limit holds: there the grain’s clock shows ∆τ/γ, and its lengths along the way are at most γ(1 + |v|/C)C∆τ, so ℓ² < 5γ²C²∆τ², and ∆τ is above ℓ/(√5 γC), which is more than the number in the theorem.

**One more limit, for the reader of our own fluid.** On the page about our own fluid (page 13.5b in this file) the velocity belongs to the one reader who reads no energy flow. For a region with grains there’s exactly one such reader too, and γ of that reader has the same limit as in number 4. Put sums over the grains, divided by the volume of the region, in the place of the sums over the population. Sections 3.1 to 3.3 of that page and its inequality (3.4), γ²w ≤ E, only use that the number and the energy are above 0 and finite and that C|p| < e. (There E is an energy.) That reader reads ε_a ≥ E_{0a}, and w is the sum of ε_a²/e_a. By the Cauchy–Schwarz inequality γ² ≤ E/w ≤ (∑e_a/∑ε_a)² ≤ (∑e_a/∑E_{0a})².

**What’s known.** Every step is elementary: sums, averages, the triangle inequality. We don’t claim that any of it is new. That breakdowns leave the range where a fluid can be treated as smooth is an old remark, and many people have made it. For particles of quantum physics that hold on to each other by electric forces, a floor under the whole energy is a famous theorem (Dyson and Lenard, 1967; Lieb and Thirring, 1975). It isn’t the same as our floor, which is under the shared energy alone.

**Three objections, and our answers.**

- **“You put in what you wanted to get out.”** In part. That there’s a next step is put in, and the page says so. What comes out is that the steps don’t pile up, that one limit on the squared spin holds for cells of every size, and which premise each limit rests on.
- **“Any fluid of finitely many particles is finite. Who needs a theorem?”** The example without a floor is a fluid of two particles, and it isn’t finite. Neither is the one where the energy is handed over late. And the first example in section 5 never gets to one second.
- **“So you’ve explained why real fluids don’t blow up.”** Only if real matter keeps to the five premises. That’s a statement about nature, and no proof on paper can settle it.

**In Lean.** Nothing on this page.

Written by Chris Bergstrom with significant help from Claude

END OF FILE. Pages 13.5, 13.5a, 13.5d, 13.5c, 13.5b and 13.5e, version 5 of 1 January 2027.
