# Navier–Stokes, pages 13.5 to 13.5d, part 5 of 13

From page 13.5a (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-zeros.html), version 3 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-6.md

---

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

---

END OF PART 5 of 13. The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-6.md
