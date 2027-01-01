# Navier–Stokes, pages 13.5 to 13.5e, part 14 of 14

From page 13.5e (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-whole-grains.html), version 5 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

This is the last part.

---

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

---

END OF PART 14 of 14. This is the last part.
