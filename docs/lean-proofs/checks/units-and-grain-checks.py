"""Numerical checks for the page "Fundamental Units of Measurement" (27 December 2026).

Page: ../fundamental-units.html
Run from any folder:  python units-and-grain-checks.py
It recomputes every relation and every decimal in the page's rows, then looks for each decimal on the page.
Double precision throughout; exact fractions where a value is exact. Decimals on the page show 10 significant digits.

Sections 5 to 8 work in model units: C = 1, hbar = 1, L0 = 1. The inequalities they test do not depend on units.
A displacement inside spin or color is taken along one unit generator. In its eigenbasis the generator is a
combination of the diagonal ones, so a mode's phase is (weight . direction) x angle. The weights are listed below
and are tested against the Casimir values before they are used.
"""
import cmath
import math
import random
import sys
from fractions import Fraction
from pathlib import Path

PI = math.pi
H_PLANCK = 6.62607015e-34          # J s, exact
C_LIGHT = 299792458.0              # m/s, exact
E_CHARGE = 1.602176634e-19         # C, exact
HBAR = H_PLANCK / (2 * PI)
failures = []
lines = []
rng = random.Random(27122026)


def check(name, ok, detail=''):
    lines.append(('PASS  ' if ok else 'FAIL  ') + name + (('  ' + detail) if detail else ''))
    if not ok:
        failures.append(name)


def close(a, b, tol=1e-12):
    return abs(a - b) <= tol * max(1.0, abs(a), abs(b))


def sig10(x):
    """x at 10 significant digits, as the page prints it."""
    e = math.floor(math.log10(abs(x)))
    if -1 <= e < 10:
        return '%.*f' % (9 - e, x)
    return '%.9f × 10^%d' % (x / 10 ** e, e)


# ---------------------------------------------------------------- 1. the fixed products
hC = H_PLANCK * C_LIGHT
hbarC = HBAR * C_LIGHT
check('h C = 1.986445857 × 10^-25 J m', sig10(hC) == '1.986445857 × 10^-25', sig10(hC))
check('hbar C = 3.161526773 × 10^-26 J m', sig10(hbarC) == '3.161526773 × 10^-26', sig10(hbarC))
check('q0 = e/3 = 5.34058878 × 10^-20 C', close(E_CHARGE / 3, 5.34058878e-20, 1e-15), repr(E_CHARGE / 3))
check('3 q0 = e exactly', Fraction(1602176634, 3) * 3 == 1602176634)

# ---------------------------------------------------------------- 2. the units that follow from one length
ok = True
for _ in range(2000):
    R_E = 10 ** rng.uniform(-20, -8)                 # metres per radian, any positive value
    L_E = 2 * PI * R_E
    lam = L_E / 3                                    # the reference wavelength
    tau = lam / C_LIGHT                              # the time of one complete wavelength
    L0, T0 = lam / (2 * PI), lam / (2 * PI) / C_LIGHT
    E0 = HBAR / T0
    ok &= close(L0, R_E / 3) and close(tau, 2 * PI * T0) and close(H_PLANCK / tau, E0)
    ok &= close(E0 * lam, hC) and close(E0 * L0, hbarC) and close(E0 * T0, HBAR) and close(L0 / T0, C_LIGHT)
check('λref = LE/3, τref = λref/C = 2π T0, L0 = RE/3, E0 = h/τref = hbar/T0, E0 λref = h C, E0 T0 = hbar, L0/T0 = C',
      ok, '2,000 random charge radii')

# ---------------------------------------------------------------- 3. the reference wave
def rest2_T0(s, u):
    """(Ω0 T0)^2 for the uniform wave: the rest constant k0^2 = 1/(4 RS^2) + 1/RC^2, exact."""
    return (Fraction(1, 4) / (s * s) + 1 / Fraction(u * u)) / 9


def omega2_T0(n, jj1, c2, s, u):
    """(Ω T0)^2 for a rest mode: [n^2 + j(j+1)/s^2 + C2/u^2] / 9 + (Ω0 T0)^2, exact."""
    return (Fraction(n * n) + Fraction(jj1) / (s * s) + Fraction(c2) / (u * u)) / 9 + rest2_T0(s, u)


def above(n, jj1, c2, s, u):
    """(Ω^2 − Ω0^2) T0^2: how far a rest mode lies above the uniform wave."""
    return omega2_T0(n, jj1, c2, s, u) - rest2_T0(s, u)


check('reference wave n = ±3, j = 0, (a,b) = (0,0): (Ω3^2 − Ω0^2) T0^2 = 1',
      above(3, 0, 0, Fraction(1), Fraction(1)) == 1 and above(-3, 0, 0, Fraction(7, 5), Fraction(2, 9)) == 1)
check('equal radii: the uniform wave has (Ω0 T0)^2 = 5/36 and the reference wave (Ω3 T0)^2 = 41/36',
      rest2_T0(Fraction(1), Fraction(1)) == Fraction(5, 36) and omega2_T0(3, 0, 0, Fraction(1), Fraction(1)) == Fraction(41, 36))
check('every rest mode with its constant: (Ω T0)^2 = [n^2 + (j + 1/2)^2/s^2 + (C2 + 1)/u^2] / 9',
      all(omega2_T0(n, Fraction(t * (t + 2), 4), c, s, u) == (n * n + Fraction((t + 1) ** 2, 4) / (s * s) + (c + 1) / (u * u)) / 9
          for n in range(-4, 5) for t in range(6) for c in (Fraction(0), Fraction(4, 3), Fraction(3)) for s in (Fraction(1, 2), Fraction(7, 5)) for u in (Fraction(3, 4), Fraction(2))))
wl = [Fraction(1, abs(n)) for n in range(-60, 61) if n != 0 and n % 3 == 0]      # λn / LE for charge alone
check('charge alone, n in 3Z: the longest wavelength is LE/3', max(wl) == Fraction(1, 3))
check('charge alone: wavelengths LE/|n| fall below any bound as |n| grows',
      all(Fraction(1, 3 * m) < Fraction(1, 3 * (m - 1)) for m in range(2, 500)) and Fraction(1, 3 * 10 ** 9) < Fraction(1, 10 ** 9))
spin_only = above(0, 2, 0, Fraction(1), Fraction(1))
check('equal radii: the spin-only mode j = 1 has (Ω^2 − Ω0^2) T0^2 = 2/9, whose root is √2/3 = 0.4714045208',
      spin_only == Fraction(2, 9) and sig10(math.sqrt(2) / 3) == '0.4714045208')
check('equal radii: the color-only mode (1,1) has (Ω^2 − Ω0^2) T0^2 = 1/3; it lies below the reference wave when u > 1/√3 = 0.5773502692',
      above(0, 0, 3, Fraction(1), Fraction(1)) == Fraction(1, 3) and sig10(1 / math.sqrt(3)) == '0.5773502692'
      and above(0, 0, 3, Fraction(1), Fraction(57, 100)) > 1 > above(0, 0, 3, Fraction(1), Fraction(58, 100)))
check('the spin-only mode j = 1 lies below the reference wave when s > √2/3',
      above(0, 2, 0, Fraction(47, 100), Fraction(1)) > 1 > above(0, 2, 0, Fraction(48, 100), Fraction(1)))
check('the mixed mode n = -1, j = 1/2, (1,0) lies below the reference wave when 3/(4 s^2) + 4/(3 u^2) < 8',
      above(-1, Fraction(3, 4), Fraction(4, 3), Fraction(47, 100), Fraction(577, 1000)) < 1
      and above(0, 2, 0, Fraction(47, 100), Fraction(577, 1000)) > 1 and above(0, 0, 3, Fraction(47, 100), Fraction(577, 1000)) > 1,
      'at s = 0.47, u = 0.577 it is %.4f above the uniform wave while the spin-only and color-only modes are more than 1 above it'
      % float(above(-1, Fraction(3, 4), Fraction(4, 3), Fraction(47, 100), Fraction(577, 1000))))


def allowed(n, twoj, a, b):
    """Ordinary scalar: n ≡ κ ≡ −τ (mod 3) with κ = 2m for some m from −j to j and τ ≡ a − b."""
    return (n + (a - b)) % 3 == 0 and any((k - n) % 3 == 0 for k in range(-twoj, twoj + 1, 2))


ok = True
labels = [(n, twoj, a, b) for n in range(-7, 8) for twoj in range(0, 7) for a in range(0, 5) for b in range(0, 5)
          if allowed(n, twoj, a, b) and (n, twoj, a, b) != (0, 0, 0, 0)]
for _ in range(400):
    s, uu = Fraction(rng.randint(5, 400), 100), Fraction(rng.randint(5, 400), 100)
    ok &= all(omega2_T0(n, Fraction(twoj * (twoj + 2), 4), Fraction(a * a + a * b + b * b + 3 * a + 3 * b, 3), s, uu) > rest2_T0(s, uu)
              for n, twoj, a, b in labels)
    lowest = min(above(n, Fraction(twoj * (twoj + 2), 4), Fraction(a * a + a * b + b * b + 3 * a + 3 * b, 3), s, uu)
                 for n, twoj, a, b in labels)
    four = min(Fraction(1), Fraction(2) / (9 * s * s), Fraction(1) / (3 * uu * uu),
               (1 + Fraction(3, 4) / (s * s) + Fraction(4, 3) / (uu * uu)) / 9)
    ok &= lowest == four
check('the uniform wave is the lowest; the next allowed rest mode is always one of four: (±3,0,(0,0)), (0,1,(0,0)), (0,0,(1,1)) or (∓1,1/2,(1,0) or (0,1))',
      ok, '%d allowed labels, 400 random pairs s, u' % len(labels))
check('which rest mode comes next above the uniform wave depends on s and u',
      above(0, 2, 0, Fraction(1, 3), Fraction(1)) > 1 > above(0, 2, 0, Fraction(1), Fraction(1)),
      'spin-only above the reference wave at s = 1/3, below it at s = 1')

# ---------------------------------------------------------------- 4. weights of the generators
S3 = math.sqrt(3.0)
FUND = [(0.5, 0.5 / S3), (-0.5, 0.5 / S3), (0.0, -1.0 / S3)]


def sym_weights(k):
    """Weights of the symmetric product of k fundamentals, the representation (k, 0)."""
    out = []

    def rec(start, left, acc):
        if left == 0:
            out.append(acc)
            return
        for i in range(start, 3):
            rec(i, left - 1, (acc[0] + FUND[i][0], acc[1] + FUND[i][1]))
    rec(0, k, (0.0, 0.0))
    return out


COLOR = {
    (0, 0): [(0.0, 0.0)],
    (1, 0): FUND,
    (0, 1): [(-a, -b) for a, b in FUND],
    (1, 1): [(1.0, 0.0), (-1.0, 0.0), (0.5, S3 / 2), (-0.5, S3 / 2), (0.5, -S3 / 2), (-0.5, -S3 / 2), (0.0, 0.0), (0.0, 0.0)],
    (2, 0): sym_weights(2),
    (3, 0): sym_weights(3),
}
SPIN = {Fraction(k, 2): [float(Fraction(k, 2) - i) for i in range(k + 1)] for k in range(0, 5)}


def casimir3(a, b):
    return (a * a + a * b + b * b + 3 * a + 3 * b) / 3.0


ok = True
for (a, b), ws in COLOR.items():
    dim = (a + 1) * (b + 1) * (a + b + 2) // 2
    ok &= len(ws) == dim and close(sum(x * x + y * y for x, y in ws), dim * casimir3(a, b) / 4)
check('color weights: dimension and Σ|w|^2 = dim · C2(a,b)/4 for (0,0), (1,0), (0,1), (1,1), (2,0), (3,0)', ok)
ok = all(close(sum(m * m for m in ms), (2 * float(j) + 1) * float(j) * (float(j) + 1) / 3) for j, ms in SPIN.items())
check('spin weights: Σ m^2 = (2j+1) j(j+1)/3 for j = 0 to 2', ok)
ok = True
for _ in range(4000):
    al = rng.uniform(0, 2 * PI)
    for (a, b), ws in COLOR.items():
        ok &= all((x * math.cos(al) + y * math.sin(al)) ** 2 <= casimir3(a, b) + 1e-12 for x, y in ws)
ok &= all(m * m <= float(j) * (float(j) + 1) + 1e-12 for j, ms in SPIN.items() for m in ms)
check('every eigenvalue μ of a unit generator has μ^2 ≤ j(j+1) for spin and μ^2 ≤ C2(a,b) for color', ok, '4,000 directions')

# ---------------------------------------------------------------- 5. the overlap in all 16 directions
u = 2.0
for _ in range(60):
    u -= (u * math.sin(u) - 1 + math.cos(u)) / (u * math.cos(u))
M = (1 - math.cos(u)) / u
check('M = max over u > 0 of (1 − cos u)/u = 0.724611', abs(M - 0.724611) < 5e-7 and all((1 - math.cos(v)) <= M * v + 1e-15 for v in [i * 0.001 for i in range(1, 60000)]),
      'M = %.10f at u = %.6f' % (M, u))
check('one grain with energy E0: d16 ≥ (1 − η) L0/M, 1/M = 1.380050140 and 1/(2π M) = 0.2196418014',
      sig10(1 / M) == '1.380050140' and sig10(1 / (2 * PI * M)) == '0.2196418014', sig10(1 / M) + ', ' + sig10(1 / (2 * PI * M)))


def packet(R_E, R_S, R_C):
    """A random free packet: components (share, k, n, m, color weight, j(j+1), C2)."""
    comps = []
    modes = rng.randint(1, 5)
    shares = [rng.random() + 1e-3 for _ in range(modes)]
    for sh in shares:
        k = [rng.gauss(0, 1) * rng.choice([0.0, 0.3, 1.0, 3.0]) for _ in range(3)]
        n = rng.randint(-6, 6)
        j = rng.choice(list(SPIN))
        ab = rng.choice(list(COLOR))
        pm = [rng.random() + 1e-3 for _ in SPIN[j]]
        pc = [rng.random() + 1e-3 for _ in COLOR[ab]]
        for m, a1 in zip(SPIN[j], pm):
            for w, a2 in zip(COLOR[ab], pc):
                comps.append((sh * a1 * a2, k, n, m, w, float(j) * (float(j) + 1), casimir3(*ab)))
    tot = sum(c[0] for c in comps)
    return [(c[0] / tot,) + c[1:] for c in comps]


def freq(c, R_E, R_S, R_C):
    """D1 with C = 1: ω^2 = |k|^2 + n^2/RE^2 + j(j+1)/RS^2 + C2/RC^2 + k0^2, k0^2 = 1/(4 RS^2) + 1/RC^2."""
    _, k, n, m, w, jj1, c2 = c
    return math.sqrt(sum(x * x for x in k) + n * n / R_E ** 2 + (jj1 + 0.25) / R_S ** 2 + (c2 + 1) / R_C ** 2)


def overlap(comps, radii, X, al):
    """A = Σ w exp(iφ), φ = k·x + n σE/RE + m σS/RS + (weight·direction) σC/RC − ω t."""
    R_E, R_S, R_C = radii
    x, sE, sS, sC, t = X
    A = 0j
    phases = []
    for c in comps:
        wt, k, n, m, w, jj1, c2 = c
        ph = (sum(a * b for a, b in zip(k, x)) + n * sE / R_E + m * sS / R_S
              + (w[0] * math.cos(al) + w[1] * math.sin(al)) * sC / R_C - freq(c, *radii) * t)
        phases.append((wt, ph))
        A += wt * cmath.exp(1j * ph)
    return A, phases


def random_case():
    radii = (3.0, 3.0 * 10 ** rng.uniform(-0.7, 0.7), 3.0 * 10 ** rng.uniform(-0.7, 0.7))     # RE = 3 L0, s and u free
    comps = packet(*radii)
    mean_w = sum(c[0] * freq(c, *radii) for c in comps)                                        # E/Q
    scale = 10 ** rng.uniform(-2, 0.8) / mean_w
    X = ([rng.gauss(0, 1) * scale for _ in range(3)], rng.gauss(0, 1) * scale, rng.gauss(0, 1) * scale,
         rng.gauss(0, 1) * scale, rng.gauss(0, 1) * scale)
    return radii, comps, mean_w, X, rng.uniform(0, 2 * PI)


def norm15(X):
    x, sE, sS, sC, _ = X
    return math.sqrt(sum(a * a for a in x) + sE * sE + sS * sS + sC * sC)


worst = 0.0
ok_bound = ok_phase = ok_rev = True
for _ in range(20000):
    radii, comps, mean_w, X, al = random_case()
    A, phases = overlap(comps, radii, X, al)
    d16 = norm15(X) + abs(X[4])
    ok_phase &= all(abs(ph) <= freq(c, *radii) * d16 + 1e-9 for (wt, ph), c in zip(phases, comps))
    bound = M * mean_w * d16
    ok_bound &= (1 - abs(A)) <= bound + 1e-12
    worst = max(worst, (1 - abs(A)) / bound)
    Xr = ([-a for a in X[0]], -X[1], -X[2], -X[3], -X[4])
    Ar, _ = overlap(comps, radii, Xr, al)
    ok_rev &= abs(Ar - A.conjugate()) < 1e-12
check('every mode: |φ| ≤ (ω/C)(‖ΔQ‖ + C|t|), ‖ΔQ‖^2 = ‖x‖^2 + σE^2 + σS^2 + σC^2', ok_phase, '20,000 random packets and displacements')
check('all 16 directions: 1 − |A| ≤ M (E/Q) d16 / C, so |A| ≤ η gives M E d16 ≥ (1 − η) Q C', ok_bound,
      'largest (1 − |A|) / bound found: %.6f' % worst)
check('back and forward: A(−displacement) is the complex conjugate of A(displacement), so |A| is the same', ok_rev)

# ---------------------------------------------------------------- 6. the stretch
ok_all = ok_fixed = True
for _ in range(5000):
    radii, comps, mean_w, X, al = random_case()
    g = rng.uniform(1.0, 12.0)
    stretched = [(c[0], [a / g for a in c[1]]) + c[2:] for c in comps]
    radii_g = tuple(r * g for r in radii)
    ok_all &= all(close(freq(cs, *radii_g), freq(c, *radii) / g) for cs, c in zip(stretched, comps))
    Ar, _ = overlap(stretched, radii_g, X, al)
    Xg = ([a / g for a in X[0]], X[1] / g, X[2] / g, X[3] / g, X[4] / g)
    Ae, _ = overlap(comps, radii, Xg, al)
    ok_all &= abs(Ar - Ae) < 1e-10
check('radii and wave vectors stretched together by g: every ω ↦ ω/g and A_r(X) = A_e(X/g) in all 16 directions', ok_all, '5,000 random cases')
lam = 1.0
for alpha in (2.0, 7.5):                                                     # the scale orbit at rest, reference wave
    Tn, Ln, En = alpha * 1.0, alpha * lam, 1.0 / alpha
    ok_fixed &= close(En * Tn, 1.0) and close(Ln / Tn, 1.0)
check('scale orbit (L, T, E) ↦ (αL, αT, E/α): E T and L/T do not change', ok_fixed)
c_rest = (1.0, [0.4, 0.0, 0.0], 3, 0.0, (0.0, 0.0), 0.0, 0.0)               # reference wave with a small k, RE = 3
w_e = freq(c_rest, 3.0, 3.0, 3.0)
c_str = (1.0, [0.2, 0.0, 0.0], 3, 0.0, (0.0, 0.0), 0.0, 0.0)
w_r = freq(c_str, 3.0, 3.0, 3.0)
check('radii fixed, g = 2, a wave with rest frequency: ω is not ω/g', not close(w_r, w_e / 2) and close(w_r ** 2, 1.0 + 5 / 36 + 0.04),
      'ω_e = %.10f, ω_r = %.10f, ω_e/2 = %.10f' % (w_e, w_r, w_e / 2))
pair_e = [(0.5, [0.4, 0.0, 0.0], 3, 0.0, (0.0, 0.0), 0.0, 0.0), (0.5, [-0.4, 0.0, 0.0], 3, 0.0, (0.0, 0.0), 0.0, 0.0)]
pair_r = [(0.5, [0.2, 0.0, 0.0], 3, 0.0, (0.0, 0.0), 0.0, 0.0), (0.5, [-0.2, 0.0, 0.0], 3, 0.0, (0.0, 0.0), 0.0, 0.0)]
worst_A = worst_abs = worst_t0 = 0.0
for _ in range(2000):
    X = ([rng.uniform(-9, 9), 0.0, 0.0], 0.0, 0.0, 0.0, rng.uniform(-9, 9))
    Xg = ([X[0][0] / 2, 0.0, 0.0], 0.0, 0.0, 0.0, X[4] / 2)
    Ar, _ = overlap(pair_r, (3.0, 3.0, 3.0), X, 0.0)
    Ae, _ = overlap(pair_e, (3.0, 3.0, 3.0), Xg, 0.0)
    worst_A, worst_abs = max(worst_A, abs(Ar - Ae)), max(worst_abs, abs(abs(Ar) - abs(Ae)))
    X0 = (X[0], 0.0, 0.0, 0.0, 0.0)
    Ar0, _ = overlap([c_str, pair_r[1]], (3.0, 3.0, 3.0), X0, 0.0)
    Ae0, _ = overlap([c_rest, pair_e[1]], (3.0, 3.0, 3.0), ([X[0][0] / 2, 0.0, 0.0], 0.0, 0.0, 0.0, 0.0), 0.0)
    worst_t0 = max(worst_t0, abs(Ar0 - Ae0))
check('radii fixed, g = 2, two modes ±k with one rest frequency: A_r(X) is not A_e(X/g), yet |A_r(X)| = |A_e(X/g)|',
      worst_A > 1.0 and worst_abs < 1e-12, 'largest difference of A: %.4f; of |A|: %.1e' % (worst_A, worst_abs))
check('radii fixed, g = 2, t = 0 and a displacement in M3 alone: A_r(x) = A_e(x/g)', worst_t0 < 1e-12)
light = lambda k: math.sqrt(sum(x * x for x in k))                           # light: ω = C‖k‖, no rest constant
check('radii fixed, g = 2, light, no rest frequency: ω is ω/g', close(light([0.2, 0.0, 0.0]), light([0.4, 0.0, 0.0]) / 2))
c_un, c_un2 = (1.0, [0.4, 0.0, 0.0], 0, 0.0, (0.0, 0.0), 0.0, 0.0), (1.0, [0.2, 0.0, 0.0], 0, 0.0, (0.0, 0.0), 0.0, 0.0)
check('radii fixed, g = 2, the uniform wave has a rest frequency: ω is not ω/g', not close(freq(c_un2, 3.0, 3.0, 3.0), freq(c_un, 3.0, 3.0, 3.0) / 2))

# ---------------------------------------------------------------- 7. windows, back and forward
check('cos u ≥ 1 − (2/π)(u + sin u) for u ≥ 0',
      all(math.cos(v) >= 1 - (2 / PI) * (v + math.sin(v)) - 1e-12 for v in [i * 0.001 for i in range(0, 80000)]))
ok_sign = ok_mean = True
for _ in range(20000):
    radii, comps, mean_w, X, al = random_case()
    t = X[4] if abs(X[4]) > 1e-9 else 0.1
    shrink = rng.random() * abs(t) / max(norm15(X), 1e-30)                    # put the displacement inside the window
    Xc = ([a * shrink for a in X[0]], X[1] * shrink, X[2] * shrink, X[3] * shrink, t)
    _, phases = overlap(comps, radii, Xc, al)
    sgn = -1.0 if t > 0 else 1.0
    ok_sign &= all(ph * sgn >= -1e-9 for _, ph in phases)
    ok_mean &= sum(wt * abs(ph) for wt, ph in phases) <= 2 * mean_w * abs(t) + 1e-9
check('inside the window ‖ΔQ‖ ≤ C|t|, forward or back: every phase has one sign', ok_sign, '20,000 random cases, both signs of t')
check('inside the window: Σ w|φ| ≤ 2 (E/Q)|t|, so A = 0 needs E ≥ πQ/(4|t|)', ok_mean)
check('one grain with energy E0: A(t) = 0 needs |t| ≥ π hbar/(2 E0) = (π/2) T0 = τref/4',
      close(PI * HBAR / (2 * (HBAR / 1.7e-21)), (PI / 2) * 1.7e-21) and close((PI / 2) * 1.7e-21, 2 * PI * 1.7e-21 / 4), 'T0 = 1.7e-21 s as an example')
check('π hbar/2 = h/4, π hbar/(2√2) = h/(4√2) and π hbar/4 = h/8',
      close(PI * HBAR / 2, H_PLANCK / 4) and close(PI * HBAR / (2 * math.sqrt(2)), H_PLANCK / (4 * math.sqrt(2))) and close(PI * HBAR / 4, H_PLANCK / 8))
ok = True
for w1, w2 in ((0.0, 1.0), (0.3, 1.0), (1.0, 2.5)):                          # two modes, equal shares, time only
    tz = PI / (w2 - w1)
    for sgn in (1, -1):
        A = 0.5 * (cmath.exp(-1j * w1 * sgn * tz) + cmath.exp(-1j * w2 * sgn * tz))
        ok &= abs(A) < 1e-12 and (w1 + w2) / 2 * tz >= PI / 2 - 1e-12
check('time only: two modes with equal shares first reach A = 0 at t = ±π/(ω2 − ω1), and E|t| ≥ πQ/2 at both', ok,
      'equality when ω1 = 0')

# ---------------------------------------------------------------- 8. the proposed lookback law
def g_look(x):
    return 1 / math.sqrt(1 - 2 * x * x)


table = {0.0: '1.00', 0.3: '1.10', 0.5: '1.41', 0.6: '1.89', 0.7: '7.07'}
check('g = 1/√(1 − 2L²/H²): 1.00, 1.10, 1.41, 1.89, 7.07 at L/H = 0, 0.3, 0.5, 0.6, 0.7',
      all('%.2f' % g_look(x) == v for x, v in table.items()))
check('the expression contains L only as L²: the same value at −L', all(g_look(-x) == g_look(x) for x in table))
check('the expression grows without bound as |L|/H approaches 1/√2', g_look(1 / math.sqrt(2) - 1e-12) > 1e5)

# ---------------------------------------------------------------- 9. the decimals on the page
here = Path(__file__).resolve().parent
page = Path(sys.argv[1]) if len(sys.argv) > 1 else here.parent / 'fundamental-units.html'
if page.exists():
    text = page.read_text(encoding='utf-8')
    for dec in ('299,792,458', '6.62607015', '1.986445857', '3.161526773', '5.34058878', '1.602176634', '0.724611', '0.4714045208',
                '0.5773502692', '1.380050140', '0.2196418014'):
        check('the page prints ' + dec, dec in text)
    check('the page has a section "To be determined"', 'id="tbd"' in text)
else:
    lines.append('NOTE  page not found: ' + str(page))

for ln in lines:
    print(ln)
print()
print('%d checks, %d failed' % (len([l for l in lines if l[:4] in ('PASS', 'FAIL')]), len(failures)))
sys.exit(1 if failures else 0)
