# Navier–Stokes, pages 13.5 to 13.5e, part 12 of 14

From page 13.5b (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-own-fluid.html), version 5 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-13.md

---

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

---

END OF PART 12 of 14. The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-13.md
