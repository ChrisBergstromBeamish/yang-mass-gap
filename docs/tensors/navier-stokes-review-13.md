# Navier–Stokes, pages 13.5 to 13.5e, part 13 of 14

From page 13.5b (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-own-fluid.html), version 5 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-14.md

---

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

---

END OF PART 13 of 14. The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-14.md
