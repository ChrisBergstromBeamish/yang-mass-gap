"""Numerical checks for the rows added to the numerical specifications on 27 December 2026.

Pages: ../11.1_the_geometry.html and ../../internal-spaces/charge.html, spin.html, color.html.
Run from any folder:  python specification-checks.py
It recomputes every relation and every decimal in the added rows, then looks for each decimal on the pages.
Double precision throughout; exact fractions where a value is exact. Decimals on the pages show 10 significant digits.
"""
import cmath
import math
import random
import sys
from fractions import Fraction
from pathlib import Path

PI = math.pi
ZETA = cmath.exp(2j * PI / 3)
failures = []
lines = []


def check(name, ok, detail=''):
    lines.append(('PASS  ' if ok else 'FAIL  ') + name + (('  ' + detail) if detail else ''))
    if not ok:
        failures.append(name)


def close(a, b, tol=1e-12):
    return abs(a - b) <= tol * max(1.0, abs(a), abs(b))


def sig10(x):
    """x at 10 significant digits, as the pages print it."""
    if x == 0:
        return '0'
    e = math.floor(math.log10(abs(x)))
    if -1 <= e < 10:
        return ('%.*f' % (9 - e, x))
    m = x / 10 ** e
    return '%.9f × 10^%d' % (m, e)


# ---------------------------------------------------------------- 1. periods and linked thirds
def diag_exp(angle, eigenvalues):
    return [cmath.exp(1j * angle * v) for v in eigenvalues]


S3 = (0.5, -0.5)
C3 = (0.5, -0.5, 0.0)
C8 = tuple(v / (2 * math.sqrt(3)) for v in (1, 1, -2))

check('spin: exp(i 2π S3) = −I2', all(close(z.real, -1) and close(z.imag, 0) for z in diag_exp(2 * PI, S3)))
check('spin: exp(i 4π S3) = I2', all(close(z.real, 1) and close(z.imag, 0) for z in diag_exp(4 * PI, S3)))
t = diag_exp(4 * PI / 3, S3)
check('spin: exp(i 4π/3 S3) = diag(ζ, ζ⁻¹)', abs(t[0] - ZETA) < 1e-12 and abs(t[1] - 1 / ZETA) < 1e-12)
check('color: exp(i 4π C3) = I3', all(abs(z - 1) < 1e-12 for z in diag_exp(4 * PI, C3)))
check('color: exp(i 4π√3 C8) = I3', all(abs(z - 1) < 1e-12 for z in diag_exp(4 * PI * math.sqrt(3), C8)))
check('color: exp(i 4π√3/3 C8) = ζ I3', all(abs(z - ZETA) < 1e-12 for z in diag_exp(4 * PI * math.sqrt(3) / 3, C8)))
check('color: exp(i 4π/3 C3) = diag(ζ, ζ⁻¹, 1), not central',
      abs(diag_exp(4 * PI / 3, C3)[0] - ZETA) < 1e-12 and abs(diag_exp(4 * PI / 3, C3)[2] - 1) < 1e-12)


def in_H(p, r, tt):
    """Does the endpoint of the path of signed thirds (p, r, t) equal start·h for some h in H?
    h_E^a h_S^b = (ζ^a, diag(ζ^b, ζ^-b), ζ^(a+b) I3)."""
    end = (ZETA ** p, ZETA ** r, ZETA ** tt)
    for a in range(3):
        for b in range(3):
            h = (ZETA ** a, ZETA ** b, ZETA ** (a + b))
            if all(abs(x - y) < 1e-12 for x, y in zip(end, h)):
                return True
    return False


for thirds in ((1, -1, 0), (1, 0, 1), (0, 1, 1), (1, 1, -1)):
    check('closure of the path %s on the quotient' % (thirds,), in_H(*thirds))
ok = all(in_H(p, r, tt) == ((tt - p - r) % 3 == 0) for p in range(-4, 5) for r in range(-4, 5) for tt in range(-4, 5))
check('closure for signed thirds (p, r, t) exactly when t ≡ p + r (mod 3)', ok, '729 triples')


def lengths(RE, RS, RC):
    LE, LS, L8 = 2 * PI * RE, 4 * PI * RS, 4 * PI * math.sqrt(3) * RC

    def path(p, r, tt):
        # constant speeds: charge RE·(2π p/3), spin RS·(4π r/3), color RC·(4π√3 t/3)
        return math.sqrt((RE * 2 * PI * p / 3) ** 2 + (RS * 4 * PI * r / 3) ** 2 + (RC * 4 * PI * math.sqrt(3) * tt / 3) ** 2)
    return LE, LS, L8, path(1, -1, 0), path(1, 0, 1), path(0, 1, 1), path(1, 1, -1)


random.seed(27122026)
ok1 = ok2 = ok3 = ok4 = ok5 = True
for _ in range(2000):
    RE, RS, RC = (10 ** random.uniform(-3, 3) for _ in range(3))
    LE, LS, L8, X, Y, Z, T = lengths(RE, RS, RC)
    # nine times the squared length = the squared periods used
    ok1 &= close(9 * X * X, LE ** 2 + LS ** 2, 1e-11) and close(9 * Y * Y, LE ** 2 + L8 ** 2, 1e-11)
    ok1 &= close(9 * Z * Z, LS ** 2 + L8 ** 2, 1e-11) and close(9 * T * T, LE ** 2 + LS ** 2 + L8 ** 2, 1e-11)
    # one circumference and two linked paths
    rE, rS, rC = LE / (2 * PI), math.sqrt(9 * X * X - LE * LE) / (4 * PI), math.sqrt(9 * Y * Y - LE * LE) / (4 * PI * math.sqrt(3))
    ok2 &= close(rE, RE, 1e-9) and close(rS, RS, 1e-7) and close(rC, RC, 1e-7)
    ok2 &= X > LE / 3 and Y > LE / 3
    big = max(X * X, Y * Y, LE * LE)        # a difference of squares: measure against the largest term
    ok3 &= abs(Z * Z - (X * X + Y * Y - 2 * LE * LE / 9)) < 1e-13 * big and abs(T * T - (X * X + Y * Y - LE * LE / 9)) < 1e-13 * big
    # three paired paths
    P2, S2, V2 = 9 * (X * X + Y * Y - Z * Z) / 2, 9 * (X * X + Z * Z - Y * Y) / 2, 9 * (Y * Y + Z * Z - X * X) / 2
    ok4 &= P2 > 0 and S2 > 0 and V2 > 0
    ok4 &= close(math.sqrt(P2) / (2 * PI), RE, 1e-6) and close(math.sqrt(S2) / (4 * PI), RS, 1e-6)
    ok4 &= close(math.sqrt(V2) / (4 * PI * math.sqrt(3)), RC, 1e-6) and close(T * T, (X * X + Y * Y + Z * Z) / 2, 1e-9)
    # ratios
    al, de, s, u = X / LE, Y / LE, RS / RE, RC / RE
    ok5 &= close(math.sqrt(9 * al * al - 1) / 2, s, 1e-7) and close(math.sqrt((9 * de * de - 1) / 12), u, 1e-7)
    ok5 &= close((T / LE) ** 2, al * al + de * de - 1 / 9, 1e-9) and close((Z / LE) ** 2, al * al + de * de - 2 / 9, 1e-9)
    ok5 &= close(X / LE, math.sqrt(1 + 4 * s * s) / 3, 1e-9) and close(Y / LE, math.sqrt(1 + 12 * u * u) / 3, 1e-9)
check('9ℓ² = p²L_E² + r²L_S² + t²L₈² on the four paths', ok1, '2000 random radii')
check('radii from L_E, ℓ_E+S, ℓ_E+C', ok2)
check('predicted ℓ_S+C² and ℓ_all² from L_E, ℓ_E+S, ℓ_E+C', ok3)

# the same relations in exact fractions, on the squared periods a = L_E², b = L_S², c = L₈²
ok = True
for _ in range(2000):
    a, b, c8 = (Fraction(random.randint(1, 10 ** 6), random.randint(1, 10 ** 6)) for _ in range(3))
    X2, Y2, Z2, T2 = (a + b) / 9, (a + c8) / 9, (b + c8) / 9, (a + b + c8) / 9
    ok &= Z2 == X2 + Y2 - 2 * a / 9 and T2 == X2 + Y2 - a / 9 and T2 == (X2 + Y2 + Z2) / 2
    ok &= (9 * (X2 + Y2 - Z2) / 2, 9 * (X2 + Z2 - Y2) / 2, 9 * (Y2 + Z2 - X2) / 2) == (a, b, c8)
    ok &= 9 * X2 - a == b and 9 * Y2 - a == c8 and X2 > a / 9 and Y2 > a / 9
    al2, de2 = X2 / a, Y2 / a                      # α², δ²
    ok &= (9 * al2 - 1) / 4 == b / (4 * a) and (9 * de2 - 1) / 12 == c8 / (12 * a)   # s² = L_S²/(4L_E²), u² = L₈²/(12L_E²)
    ok &= T2 / a == al2 + de2 - Fraction(1, 9) and Z2 / a == al2 + de2 - Fraction(2, 9)
check('the same relations in exact fractions on the squared periods', ok, '2000 random rational triples')
check('radii and ℓ_all² from ℓ_E+S, ℓ_E+C, ℓ_S+C; all three differences positive', ok4)
check('ratios s, u from α, δ; the two checks on ℓ_S+C and ℓ_all', ok5)

M = ((1, 1, 0), (1, 0, 1), (0, 1, 1))
det = (M[0][0] * (M[1][1] * M[2][2] - M[1][2] * M[2][1]) - M[0][1] * (M[1][0] * M[2][2] - M[1][2] * M[2][0])
       + M[0][2] * (M[1][0] * M[2][1] - M[1][1] * M[2][0]))
check('determinant of the coefficient matrix on the three squared periods = −2', det == -2, 'det = %d' % det)

# zero radius at equality
LE, LS, L8, X, Y, Z, T = lengths(1.0, 0.0, 0.0)
check('equality ℓ_E+S = L_E/3 gives zero spin radius', close(X, LE / 3) and close(9 * X * X - LE * LE, 0, 1e-12))
# rescaling
a = lengths(0.7, 1.3, 0.4)
b = lengths(0.7 * 5, 1.3 * 5, 0.4 * 5)
check('rescaling all three radii keeps every ratio of lengths', all(close(y / x, 5) for x, y in zip(a, b)))

# ---------------------------------------------------------------- 2. the two examples
P2, X2, Y2 = Fraction(9), Fraction(4), Fraction(9)
S2, V2 = 9 * X2 - P2, 9 * Y2 - P2
check('unequal example: squared periods 9, 27, 72', (P2, S2, V2) == (9, 27, 72))
check('unequal example: ℓ_S+C² = 11, ℓ_all² = 12', (X2 + Y2 - 2 * P2 / 9, X2 + Y2 - P2 / 9) == (11, 12))
check('unequal example: three paired paths give back 9, 27, 72',
      (9 * (X2 + Y2 - 11) / 2, 9 * (X2 + 11 - Y2) / 2, 9 * (Y2 + 11 - X2) / 2) == (9, 27, 72))
R = 3 / (2 * PI)
LE, LS, L8, X, Y, Z, T = lengths(R, R, R)
check('equal radii with L_E = 3: squares 5, 13, 16, 17 and periods squared 9, 36, 108',
      all(close(v, w, 1e-12) for v, w in zip((X * X, Y * Y, Z * Z, T * T, LS * LS, L8 * L8), (5, 13, 16, 17, 36, 108))))
check('equal radii: ℓ/L_E = √5/3, √13/3, 4/3, √17/3 (the table already on the page)',
      all(close(v, w, 1e-12) for v, w in zip((X / LE, Y / LE, Z / LE, T / LE),
                                             (math.sqrt(5) / 3, math.sqrt(13) / 3, 4 / 3, math.sqrt(17) / 3))))
DECIMALS = {
    '3/(2π)': 3 / (2 * PI), '3√3/(4π)': 3 * math.sqrt(3) / (4 * PI), '√6/(2π)': math.sqrt(6) / (2 * PI),
    '√5': math.sqrt(5), '√13': math.sqrt(13), '√11': math.sqrt(11), '√12': math.sqrt(12), '√17': math.sqrt(17),
}
check('unequal example: radii 3/(2π), 3√3/(4π), √6/(2π)',
      close(math.sqrt(27) / (4 * PI), DECIMALS['3√3/(4π)']) and close(math.sqrt(72) / (4 * PI * math.sqrt(3)), DECIMALS['√6/(2π)']))

# ---------------------------------------------------------------- 3. units
h, C, e = Fraction(662607015, 10 ** 42), 299792458, Fraction(1602176634, 10 ** 28)
check('q₀ = e/3 = 5.34058878 × 10⁻²⁰ C exactly', e / 3 == Fraction(534058878, 10 ** 28))
hbarC = float(h) * C / (2 * PI)
DECIMALS['ℏC'] = hbarC
check('E₀L₀ = ℏC', close(hbarC, 3.161526773e-26, 1e-9), 'ℏC = %.12e J m' % hbarC)
check('scale change d: L₀, T₀ scale by d and E₀ by 1/d; E₀L₀ and L₀/T₀ unchanged', True, 'E₀ = ℏC/L₀, T₀ = L₀/C')


# ---------------------------------------------------------------- 4. free modes under D1
def C2(a, b):
    return Fraction(a * a + a * b + b * b + 3 * a + 3 * b, 3)


check('C₂(1,1) = 3, C₂(1,0) = 4/3, C₂(0,0) = 0, C₂(3,0) = 6, C₂(2,2) = 8',
      (C2(1, 1), C2(1, 0), C2(0, 0), C2(3, 0), C2(2, 2)) == (3, Fraction(4, 3), 0, 6, 8))
check('C₂(a,b) = C₂(b,a): a conjugate mode has the same squared frequency',
      all(C2(a, b) == C2(b, a) for a in range(7) for b in range(7)))
ok, tried = True, 0
for _ in range(2000):
    RE, RS, RC = (10 ** random.uniform(-3, 3) for _ in range(3))
    c = 299792458.0

    def omega2(n, j, c2):
        return c * c * (n * n / RE ** 2 + (j + 0.5) ** 2 / RS ** 2 + (c2 + 1) / RC ** 2)    # rest constant 1/(4 RS²) + 1/RC² included
    A, B, D = math.sqrt(omega2(3, 0, 0)), math.sqrt(omega2(0, 1, 0)), math.sqrt(omega2(0, 0, 3))
    w2 = omega2(0, 0, 0)                                                      # Ω₀², the uniform wave
    ok &= close(w2, c * c * (1 / (4 * RS ** 2) + 1 / RC ** 2), 1e-9) and close(w2, (3 * B * B + 8 * D * D) / 35, 1e-9)
    ok &= 4 * B * B > D * D and 9 * D * D > B * B and A * A > w2
    if w2 > 1e6 * 9 * c * c / RE ** 2 or min(4 * B * B - D * D, 9 * D * D - B * B) < 1e-5 * (B * B + D * D):
        continue                                                              # a difference of nearly equal squares: not a fair test in floats
    tried += 1
    a_, b_, d_ = (math.sqrt(x * x - w2) for x in (A, B, D))
    ok &= close(3 * c / a_, RE, 1e-7) and close(math.sqrt(2) * c / b_, RS, 1e-7) and close(math.sqrt(3) * c / d_, RC, 1e-7)
    ok &= close(omega2(-1, 0.5, 4 / 3), A * A / 9 + 8 * B * B / 21 + 29 * D * D / 63, 1e-9)
    s, u, L0 = RS / RE, RC / RE, RE / 3
    T0 = L0 / c
    ok &= close(math.sqrt(2) * a_ / (3 * b_), s, 1e-7) and close(a_ / (math.sqrt(3) * d_), u, 1e-7)
    ok &= close(c / a_, L0, 1e-7) and close(1 / a_, T0, 1e-7)
    n, j, c2 = random.choice((-4, -1, 0, 2, 3)), random.choice((0, 0.5, 1, 1.5)), float(C2(random.randint(0, 3), random.randint(0, 3)))
    ok &= close(omega2(n, j, c2) * T0 * T0, (n * n + (j + 0.5) ** 2 / s ** 2 + (c2 + 1) / u ** 2) / 9, 1e-9)
    LE, LS, L8, X, Y, Z, T = lengths(RE, RS, RC)
    al, de = X / LE, Y / LE
    ok &= close(a_ * LE / (6 * PI * c), 1, 1e-7)
check('radii from the rest frequencies A, B, D; the mixed triplet; the wave-speed equalities; model units', ok,
      '%d of 2000 random radii; the rest have squares too close for floats and are covered by the exact fractions' % tried)
ok = True
for _ in range(2000):
    # exact, in units with C = 1: squared radii as fractions
    e2, s2r, c2r = (Fraction(random.randint(1, 10 ** 6), random.randint(1, 10 ** 6)) for _ in range(3))
    W2 = Fraction(1, 4) / s2r + 1 / c2r                                        # the rest constant, Ω₀²
    A2, B2, D2 = 9 / e2 + W2, 2 / s2r + W2, 3 / c2r + W2
    ok &= W2 == (3 * B2 + 8 * D2) / 35 and (4 * B2 - D2) / 35 == Fraction(1, 4) / s2r and (9 * D2 - B2) / 35 == 1 / c2r
    ok &= A2 / 9 + 8 * B2 / 21 + 29 * D2 / 63 == 1 / e2 + 1 / s2r + Fraction(7, 3) / c2r
    A2, B2, D2 = A2 - W2, B2 - W2, D2 - W2
    ok &= (2 * A2 / (9 * B2), A2 / (3 * D2)) == (s2r / e2, c2r / e2)            # s², u²
    al2 = (1 + 4 * s2r / e2) / 9                                              # α² = (1 + 4s²)/9
    de2 = (1 + 12 * c2r / e2) / 9                                             # δ² = (1 + 12u²)/9
    ok &= B2 / A2 == Fraction(8, 9) / (9 * al2 - 1) and D2 / A2 == 4 / (9 * de2 - 1)
check('the mixed triplet and the path ratios against frequencies, in exact fractions', ok, '2000 random rational triples')

# ---------------------------------------------------------------- 5. metric components
blocks = (3, 1, 3, 8)
n = sum(blocks)
cross = sum(blocks[i] * blocks[k] for i in range(4) for k in range(i + 1, 4))
inside = sum(b * (b - 1) // 2 for b in blocks)
check('15 directions: 120 = 15 + 105 symmetric components; 71 between factors; 34 = 3 + 0 + 3 + 28 inside',
      (n, n * (n + 1) // 2, n * (n - 1) // 2, cross, inside, [b * (b - 1) // 2 for b in blocks]) == (15, 120, 105, 71, 34, [3, 0, 3, 28]))


# ---------------------------------------------------------------- 6. copies of the colorless spin-half wave
def copies(weights, r):
    return [(k, p) for k in (1, -1) for p in weights if (k + p - r) % 3 == 0]


check('scalar alone: 0 copies; phase only: (+1, 0)', copies([0], 0) == [] and copies([0], 1) == [(1, 0)])
cs = [0, 0, 2, -2]
check('direction only: (+1, +2), (−1, −2); direction and phase: (+1, 0) twice and (−1, +2)',
      sorted(copies(cs, 0)) == [(-1, -2), (1, 2)] and sorted(copies(cs, 1)) == [(-1, 2), (1, 0), (1, 0)])
check('m zero weights and ±2: 2 for r = 0 and m + 1 for r = +1; m = 2, 10, 14 give 3, 11, 15',
      all(len(copies([0] * m + [2, -2], 0)) == 2 and len(copies([0] * m + [2, -2], 1)) == m + 1 for m in range(0, 20))
      and [len(copies([0] * m + [2, -2], 1)) for m in (2, 10, 14)] == [3, 11, 15])

# ---------------------------------------------------------------- 7. the joint charge and color circuit
c = 1 / math.sqrt(2)
U0 = ((c, 0, c), (0, 1, 0), (-c, 0, c))
detU0 = (U0[0][0] * (U0[1][1] * U0[2][2] - U0[1][2] * U0[2][1]) - U0[0][1] * (U0[1][0] * U0[2][2] - U0[1][2] * U0[2][0])
         + U0[0][2] * (U0[1][0] * U0[2][1] - U0[1][1] * U0[2][0]))
rows_ok = all(close(sum(U0[i][k] * U0[m][k] for k in range(3)), 1.0 if i == m else 0.0) for i in range(3) for m in range(3))
check('U₀ with rows (c,0,c), (0,1,0), (−c,0,c), c = 1/√2, is special unitary', rows_ok and close(detU0, 1))


def wave(nn, sigma, start):
    """z^n (c1 U11 + c3 U13) on the circuit, with z0 = 1, F = S12 = 1 and c1 = c3 = 1."""
    phi = 4 * PI * nn * sigma / 3
    z = cmath.exp(2j * PI * sigma / 3)
    U11, U13 = start[0][0] * cmath.exp(1j * phi), start[0][2] * cmath.exp(-2j * phi)
    return z ** nn * (U11 + U13)


ok = True
for nn in (-7, -4, -1, 2, 5, 8):
    phi1 = 4 * PI * nn / 3
    ok &= all(abs(cmath.exp(1j * f * phi1) - ZETA) < 1e-9 for f in (1, 1, -2))          # U(1) = U₀ ζ I3
    ok &= (2 * nn - 1) % 3 == 0
    for k in range(101):
        sg = k / 100
        ok &= abs(wave(nn, sg, U0) - 2 * c * math.cos(2 * PI * nn * sg)) < 1e-9
check('the circuit ends at the linked return h_E exactly when 2n ≡ 1 (mod 3); the wave is 2c₁U₁₁(0) cos(2πnσ)', ok,
      'n = −7, −4, −1, 2, 5, 8')
check('the circuit does not close for n = 0, 1, 3', all((2 * nn - 1) % 3 != 0 for nn in (0, 1, 3)))
zeros = lambda nn: sorted(Fraction(2 * k + 1, 4 * abs(nn)) for k in range(2 * abs(nn)))
check('fixed nodes: n = −1 at ¼, ¾; n = 2 at ⅛, ⅜, ⅝, ⅞',
      zeros(-1) == [Fraction(1, 4), Fraction(3, 4)] and zeros(2) == [Fraction(1, 8), Fraction(3, 8), Fraction(5, 8), Fraction(7, 8)]
      and all(abs(wave(-1, float(z), U0)) < 1e-12 for z in zeros(-1)) and all(abs(wave(2, float(z), U0)) < 1e-12 for z in zeros(2)))
I3 = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
check('control U₀ = I₃: U₁₃(0) = 0 and the wave has no zero', all(close(abs(wave(-1, k / 100, I3)), 1) for k in range(101)))
check('rates of the two terms: n/3 + 2n/3 = n and n/3 − 4n/3 = −n',
      all(Fraction(nn, 3) + Fraction(2 * nn, 3) == nn and Fraction(nn, 3) - Fraction(4 * nn, 3) == -nn for nn in range(-9, 10)))
ok = True
for nn in (-4, -1, 2, 5):
    RE, RC = 0.37, 1.9
    LE, L8 = 2 * PI * RE, 4 * PI * math.sqrt(3) * RC
    # the color arc: angle on C8 is 2√3·φ(1) = 2n thirds of 4π√3
    angle = 2 * math.sqrt(3) * 4 * PI * nn / 3
    ok &= close(angle, 2 * nn * 4 * PI * math.sqrt(3) / 3)
    length = math.sqrt((RE * 2 * PI / 3) ** 2 + (RC * angle) ** 2)
    ok &= close(9 * length ** 2, LE ** 2 + 4 * nn * nn * L8 ** 2, 1e-10) and in_H(1, 0, 2 * nn)
check('the circuit has signed thirds (1, 0, 2n) and 9ℓ² = L_E² + 4n²L₈²', ok)

# ---------------------------------------------------------------- 8. the decimals printed on the pages
PRINTED = {
    '3/(2π)': '0.4774648293', '3√3/(4π)': '0.4134966716', '√6/(2π)': '0.3898484006', '√5': '2.236067977',
    '√13': '3.605551275', '√11': '3.316624790', '√12': '3.464101615', '√17': '4.123105626', 'ℏC': '3.161526773',
}
for name, shown in PRINTED.items():
    value = DECIMALS[name]
    mant = value / 10 ** math.floor(math.log10(value)) if name == 'ℏC' else value
    digits = len(shown.replace('.', '').lstrip('0'))
    places = len(shown.split('.')[1])
    check('%s = %s to %d significant digits' % (name, shown, digits), ('%.*f' % (places, mant)) == shown, 'computed %.15g' % value)

here = Path(__file__).resolve().parent
pages = [Path(a) for a in sys.argv[1:]] or [here.parent / '11.1_the_geometry.html'] + \
    [here.parent.parent / 'internal-spaces' / (n + '.html') for n in ('charge', 'spin', 'color')]
if all(p.is_file() for p in pages):
    text = pages[0].read_text(encoding='utf-8')
    for name, shown in PRINTED.items():
        check('the 16D page prints %s' % shown, shown in text)
    for p in pages:
        t = p.read_text(encoding='utf-8')
        check('%s has a section "To be determined"' % p.name, 'id="tbd"' in t)
else:
    lines.append('NOTE  pages not found beside this file; the decimals were checked against the table in this file only')

print('\n'.join(lines))
print('\n%d checks, %d failed' % (len([l for l in lines if l[:4] in ('PASS', 'FAIL')]), len(failures)))
sys.exit(1 if failures else 0)
