# Navier–Stokes, pages 13.5 to 13.5e, part 4 of 14

From page 13.5a (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-zeros.html), version 5 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-5.md

---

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

---

END OF PART 4 of 14. The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-5.md
