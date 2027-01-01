# Navier–Stokes, pages 13.5 to 13.5e, part 8 of 14

From page 13.5d (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-speed-and-size.html), version 5 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-9.md

---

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

---

END OF PART 8 of 14. The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-9.md
