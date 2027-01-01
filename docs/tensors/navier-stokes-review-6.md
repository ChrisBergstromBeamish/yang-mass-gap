# Navier–Stokes, pages 13.5 to 13.5e, part 6 of 14

From page 13.5a (https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-zeros.html), version 5 of 1 January 2027. How to review it, and the list of all parts: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review.md

The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-7.md

---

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

---

END OF PART 6 of 14. The next part: https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-review-7.md
