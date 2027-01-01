"""Build the motions of "How Many Zeros? The Proofs" and test the laws on them.

    python navier-stokes-motions.py             every test, under a minute, needs numpy only
    python navier-stokes-motions.py FAULT       the same with one fault planted, to see that the tests can fail
                                                FAULT is one of: speed, energy, start, step, swirl

The page:  https://chrisbergstrombeamish.github.io/yang-mass-gap/docs/tensors/navier-stokes-zeros.html
Numbers in brackets, like (3.7), are formulas on that page. A test is not a proof. The proofs are on the page.

The page builds its whirls from functions that are smooth to every order. Here they are replaced by polynomial
pieces that join with eight derivatives. That is enough for the sizes H_0 to H_6, and it lets us work out those
sizes with exact fractions.
"""
import decimal
import sys
from fractions import Fraction as F
from math import comb, pi

import numpy as np

FAULT = sys.argv[1] if len(sys.argv) > 1 else ""
assert FAULT in ("", "speed", "energy", "start", "step", "swirl"), "unknown fault: " + FAULT
decimal.getcontext().prec = 80
JOIN = 8                      # how many derivatives join where two pieces meet
TOP = 5                       # the ladder is tested for n = 1 .. TOP
results = []


def report(name, value, wanted, ok):
    results.append(ok)
    print(f"  {name:<72} {value:>20}   {wanted:<22} {'ok' if ok else 'FAILS'}")


# ---------------------------------------------------------------- polynomials in r with exact fractions, {power: number}
def add(p, q, s=1):
    return {k: v for k in set(p) | set(q) if (v := p.get(k, F(0)) + s * q.get(k, F(0)))}


def mul(p, q):
    out = {}
    for a, x in p.items():
        for b, y in q.items():
            out[a + b] = out.get(a + b, F(0)) + x * y
    return {k: v for k, v in out.items() if v}


def power(p, n):
    out = {0: F(1)}
    for _ in range(n):
        out = mul(out, p)
    return out


def scale(p, c):
    return {k: c * v for k, v in p.items()}


def slope(p):
    return {k - 1: k * v for k, v in p.items() if k}


def total(p, a, b):
    """The integral of p from a to b."""
    out = sum((v * (F(b) ** (k + 1) - F(a) ** (k + 1)) / (k + 1) for k, v in p.items() if k != -1), F(0))
    if -1 in p:
        x = F(b) / F(a)
        out += p[-1] * F((decimal.Decimal(x.numerator) / decimal.Decimal(x.denominator)).ln())
    return out


def ramp(a, b):
    """1 at a, 0 at b, and JOIN derivatives are 0 at both."""
    a, b = F(a), F(b)
    up, down, out = {1: 1 / (b - a), 0: -a / (b - a)}, {1: -1 / (b - a), 0: b / (b - a)}, {}
    for i in range(JOIN + 1):
        out = add(out, scale(mul(power(up, i), power(down, JOIN + 1)), comb(JOIN + i, i)))
    return out


def size(pieces, n, order):
    """H_n of a swirl around the axis whose radial part is h(r) on each piece (a, b, h), up to an angular number.
    order = 1 for (e3 x x) h/r, order = 2 for (e3 x x) x3 h/r^2. The Laplace operator keeps the order."""
    out, ll = F(0), order * (order + 1)
    for a, b, h in pieces:
        for _ in range(n // 2):
            h = {k - 2: v * (k * (k + 1) - ll) for k, v in h.items() if k * (k + 1) != ll}
        f = mul(mul(h, h), {2: F(1)})
        if n % 2:
            g = slope(h)
            f = add(mul(mul(g, g), {2: F(1)}), scale(mul(h, h), ll))
        out += total(f, a, b)
    return out


ONE, ANG1, ANG2 = {0: F(1)}, 8 * pi / 3, 8 * pi / 15

# ---------------------------------------------------------------- 1. the small whirl that stretches, U_0 (Step 2)
chi = [(0, 1, ONE), (1, 2, ramp(1, 2))]
bump = power({2: F(-1), 0: F(1)}, JOIN + 1)
bump2 = mul(bump, {2: F(1)})
alpha = add(bump, scale(bump2, -total(mul(bump, {4: F(1)}), 0, 1) / total(mul(bump2, {4: F(1)}), 0, 1)))
assert total(mul(alpha, {4: F(1)}), 0, 1) == 0                 # so the total angular momentum is 0
draw = F(0)                                                    # the stretching of curl(chi Psi) alone, over pi
for a, b, g in chi:
    w = add(slope(slope(g)), {k - 1: 6 * v for k, v in slope(g).items()})
    draw += total(mul(mul(w, w), add({6 + k: F(8, 15) * v for k, v in g.items()},
                                     {7 + k: F(8, 35) * v for k, v in slope(g).items()})), a, b)
swirl = -F(56, 15) * total(mul(mul(slope(alpha), slope(alpha)), {4: F(1)}), 0, 1)
C2 = 4000                                                      # c^2 on the page
s_raw = float(draw + C2 * swirl) * pi
psi_part = [(a, b, mul(g, {2: F(1)})) for a, b, g in chi]
swirl_part = [(0, 1, mul(alpha, {1: F(1)}))]
u_raw = [ANG2 * float(size(psi_part, n + 1, 2)) + C2 * ANG1 * float(size(swirl_part, n, 1)) for n in range(TOP + 2)]


def small_whirl(zoom, first_size):
    """Sizes u_n and stretching s of U_0 made `zoom` times smaller, with its speed chosen so that u_1 = first_size."""
    speed = np.sqrt(first_size / (u_raw[1] / zoom))
    return np.array([speed ** 2 * u_raw[n] * float(zoom) ** (2 * n - 3) for n in range(TOP + 2)]), speed ** 3 * s_raw


def grid_test():
    """The same whirl on a grid in space: its stretching, and the same turned over."""
    n, box = 96, 4.4
    g = (np.arange(n) - n / 2) * box / n
    x = np.stack(np.meshgrid(g, g, g, indexing="ij"))
    r = np.sqrt((x ** 2).sum(0)) + 1e-300
    k = 2 * pi * np.fft.fftfreq(n, box / n)
    k[n // 2] = 0
    kk = np.stack(np.meshgrid(k, k, k, indexing="ij"))
    on_grid = lambda pieces: sum(np.where((r >= float(a)) & (r < float(b)), sum(float(v) * r ** e for e, v in h.items()), 0)
                                 for a, b, h in pieces)
    d = lambda f, i: np.fft.ifftn(1j * kk[i] * np.fft.fftn(f)).real
    curl = lambda v: np.stack([d(v[2], 1) - d(v[1], 2), d(v[0], 2) - d(v[2], 0), d(v[1], 0) - d(v[0], 1)])
    c, a = on_grid(chi), on_grid([(0, 1, alpha)])
    u = curl(np.stack([c * x[1] * x[2], -c * x[0] * x[2], 0 * c])) + C2 ** .5 * a * np.stack([-x[1], x[0], 0 * c])

    def stretching(v):
        w = curl(v)
        return sum((w[i] * w[j] * d(v[j], i)).sum() for i in range(3) for j in range(3)) * (box / n) ** 3
    return stretching(u), stretching(np.roll(u[:, ::-1, ::-1, ::-1], 1, (1, 2, 3)))


print("1. The small whirl that stretches")
there, over = grid_test()
report("its stretching on a grid, against the exact value", f"{there / s_raw - 1:.1e}", "near 0", abs(there / s_raw - 1) < 2e-3)
report("turned over: the opposite stretching", f"{over / there + 1:.1e}", "near 0", abs(over / there + 1) < 1e-6)

# ---------------------------------------------------------------- 2. one whirl with a core and a tail (Steps 1 and 3)
inner = mul(add(ONE, ramp(F(1, 2), 1), -1), {-3: F(1)})        # G: 0 up to 1/2, r^-3 from 1 on


def whirl(lam):
    lam = F(lam)
    return [(1 / (2 * lam), 1 / lam, {k + 2: v * lam ** (k + 3) for k, v in inner.items()}),
            (1 / lam, F(1, 2), {-1: F(1)}), (F(1, 2), F(1), mul(ramp(F(1, 2), 1), {-1: F(1)}))]


table = {lam: [size(whirl(lam), n, 2) for n in range(TOP + 2)] for lam in (4, 5, 7, 13)}
P, Q, exact = [], [], True
for n in range(TOP + 2):
    e = lambda lam: F(lam) ** (2 * n - 1)
    p = (table[5][n] - table[4][n]) / (e(5) - e(4))
    q = table[4][n] - p * e(4)
    exact &= all(abs(table[lam][n] - p * e(lam) - q) < F(1, 10 ** 50) for lam in table)
    P.append(ANG2 * float(p))
    Q.append(ANG2 * float(q))
u10, s10 = small_whirl(10, 0.1)
P, Q = np.array(P) + u10, np.array(Q)
print("2. One whirl with a core that shrinks and a tail that stays")
report("H_n = P_n lambda^(2n-1) + Q_n for n = 0 .. 6, four values of lambda", "exact" if exact else "no", "exact, (3.7)", exact)
report("first half of (3.8)", "holds", "P_n/2 is enough", all(P[n] * l ** (2 * n - 1.) + Q[n] >= .5 * P[n] * l ** (2 * n - 1.)
                                                            for n in range(1, TOP + 2) for l in (4, 4.5, 6, 20, 1e4)))

# ---------------------------------------------------------------- 3. Theorem 1: histories with chosen zeros
Z1, TMAX = .5, 3.
THETA = TMAX ** .5
cantor = [.5, 1.]
for _ in range(5):
    cantor = sorted(cantor + [x for a, b in zip(cantor[::2], cantor[1::2]) for x in (a + .2 * (b - a), b - .2 * (b - a))])
SETS = {"no zero": None, "one": [.5], "three": [.5, .75, .875], "forty": [1 - 2. ** -i for i in range(1, 41)],
        "uneven": [.5, .52, .9, .91, 1.], "Cantor set, 64 ends": cantor}
if FAULT == "start":
    SETS["moved"] = [.6, .8]
M = 4000


def timing(zeros):
    """Times t, steps dt, the distance d(t) of (3.10) and its slope. Every smooth stretch gets M times."""
    ends, parts = [0.] + (zeros or [Z1]) + [(zeros or [Z1])[-1] + 1], []
    y = (np.arange(M) + .5) / M
    for i in range(len(ends) - 1):
        a, b = ends[i], ends[i + 1]
        if i == 0:
            t, dt = b - (b - a) * y[::-1] ** 2, (b - a) * 2 * y[::-1] / M
            d, dd = b - t, -np.ones(M)
        elif i == len(ends) - 2:
            t, dt = a + (b - a) * y ** 2, (b - a) * 2 * y / M
            x = np.clip((t - a - .25) / .75, 0, 1)
            d = np.where(t - a < .25, t - a, .25 + .75 * (x - x ** 3 + x ** 4 / 2))
            dd = np.where(t - a < .25, 1., 1 - 3 * x ** 2 + 2 * x ** 3)
        else:
            ph = pi * y
            t, dt = a + (b - a) * (1 - np.cos(ph)) / 2, (b - a) * np.sin(ph) / 2 * pi / M
            d, dd = (b - a) * np.sin(ph) ** 2 / 4, np.cos(ph)
        if zeros is None:                                      # round the corner off, so that d stays above 0
            x = (t - Z1) / .1
            near = abs(x) < 1
            d, dd = np.where(near, .1 * (3 / 8 + 3 / 4 * x ** 2 - x ** 4 / 8), d), np.where(near, 1.5 * x - .5 * x ** 3, dd)
        parts.append((t, dt, d, dd))
    return [np.concatenate(x) for x in zip(*parts)]


TIMES = {name: timing(z) for name, z in SETS.items()}
rng = np.random.default_rng(7)
miss, angle, room, same, reading1 = 0., 0., np.inf, True, 0.
k0 = Q[0] + P[0] * Z1 ** .5 / (4 * THETA)
for trial in range(6):                                         # six frictions and six lists c_n; half the lists are tiny, so that law 4 decides
    nu = 10 ** rng.uniform(-5, -3.5)
    cn = np.array([1.] + [10 ** rng.uniform(-2, 1) for _ in range(TOP)]) * (1 if trial % 2 else 1e-40)
    runs = {}
    for name, (t, dt, d, dd) in TIMES.items():
        lam, dlam = 4 * THETA * d ** -.5, -2 * THETA * d ** -1.5 * dd
        h = [Q[0] + P[0] / lam] + [P[n] * lam ** (2 * n - 1) + Q[n] for n in range(1, TOP + 2)]
        dh = [-P[0] * dlam / lam ** 2] + [(2 * n - 1) * P[n] * lam ** (2 * n - 2) * dlam for n in range(1, TOP + 2)]
        loss = h[1] / h[0]
        done = np.cumsum(loss * dt) - loss * dt / 2
        m = np.sqrt(k0 / h[0]) * np.exp(-nu * (1.1 if FAULT == "energy" else 1) * done)          # (3.13)
        dm = -nu * loss - dh[0] / (2 * h[0])                                                    # m'/m
        runs[name] = (t, dt, lam, h, dh, m, dm)
    need = max(((2 * dm + dh[n] / h[n] + nu * h[n + 1] / h[n]) * nu ** 3 / (cn[n] * (m ** 2 * h[1]) ** 2)).max()
               for (t, dt, lam, h, dh, m, dm) in runs.values() for n in range(1, TOP + 1))
    turn = max((abs((2 * dm * h[1] + dh[1] + 2 * nu * h[2]) / (2 * s10 * m * lam ** 3))).max()
               for (t, dt, lam, h, dh, m, dm) in runs.values())
    A = max(1., 1.01 * max(need, 0) ** .25, 2 * turn) * (.1 if FAULT == "speed" else 1)          # the one large number
    early = {}
    for name, (t, dt, lam, h, dh, m, dm) in runs.items():
        H = [(A * m) ** 2 * x for x in h]
        spent = np.cumsum(H[1] * dt) - H[1] * dt / 2
        miss = max(miss, (abs(H[0] + 2 * nu * spent - A * A * k0) / (A * A * k0)).max())
        g = (H[1] * (2 * dm + dh[1] / h[1]) + 2 * nu * H[2]) / (2 * s10 * (A * m * lam) ** 3)     # (3.15)
        angle = max(angle, abs(g).max())
        for n in range(1, TOP + 1):
            right = cn[n] / nu ** 3 * H[1] ** 2 * H[n]
            room = min(room, ((right - H[n] * (2 * dm + dh[n] / h[n]) - nu * H[n + 1]) / right).min())
        early[name] = np.array([np.interp(.2, t, x) for x in (lam, A * m, g)])
        reading1 = max(reading1, abs(dm / lam).max())
    same &= all((abs(x - early["one"]) <= 1e-4 * abs(early["one"])).all() for x in early.values())
print("3. Theorem 1: no zero, one, three, forty, five uneven ones, and the 64 ends of a Cantor set")
report("law 2: energy lost = friction, across every zero, largest miss", f"{miss:.1e}", "near 0", miss < 1e-6)
report("law 3: the angle that is asked for, largest |g|", f"{angle:.3f}", "at most 1/2, (3.15)", angle < .5001)
report(f"law 4, n = 1 .. {TOP}: smallest room that is left", f"{room:.3f}", "at least 0", room >= 0)
report("one start: the same motion before the first zero", str(same), "True", same)

# ---------------------------------------------------------------- 4. Theorem 1b: copies of one whirl, energy handed on
QQ, KK, TAU = 1.5, 10, .1                                      # q, k and tau of the page
# Here the whirl is U_0 = a + eps M: nearly all swirl, and a trace that stretches along x1 and not along x2. In this program it is
# multiplied by c = 1/eps, and C2 = c^2. Its stretching is half of c^2 J_1. The sizes of M are a third of those in part 1:
# a size is a square in the matrix diag(1, 0, -1) that is the same from every side, and 1 + 0 + 1 is a third of 1 + 1 + 4.
C2 = 4000 if FAULT == "swirl" else 10 ** 8                     # epsilon = 1/10000, for law 10
s_raw = float(C2 * swirl) * pi / 2
u_raw = [ANG2 * float(size(psi_part, n + 1, 2)) / 3 + C2 * ANG1 * float(size(swirl_part, n, 1)) for n in range(TOP + 2)]
if FAULT == "step":
    KK = 2                                                     # the copy that gives for a new start is too near, and is emptied
PP, ZOOM = QQ / (QQ - 1), 40
u1b, s1b = small_whirl(ZOOM, 1.)                               # so small that the copies q^j times smaller never meet
NU = .25 * u1b[0] / u1b[1]                                     # a friction for which R = 2 nu u_1/u_0 is 1/2
R = 2 * NU * u1b[1] / u1b[0]
COPIES = KK + 50
mu = QQ ** np.arange(COPIES)
S = (np.arange(60) + .5) / 60


def kappa2(s):
    """The square of a smooth step from 0 to 1, and its slope."""
    with np.errstate(divide="ignore", over="ignore"):
        a, b = np.exp(-1 / s), np.exp(-1 / (1 - s))
    k = a / (a + b)
    dk = k * (1 - k) * (1 / s ** 2 + 1 / (1 - s) ** 2)
    return k ** 2, 2 * k * dk


K2, DK2 = kappa2(S)


def trace_of_stretching():
    # Str(U_0) and Mov(U_0) of (3.30a) on a grid: the total of |w.(w.grad)U| and the total of |U||w|^2, w = curl U, for U = a + eps M.
    # The density is eps d1 + eps^2 d2 + eps^3 d3: d1 has two parts from a and one from M, and so on. The part with three from a is 0.
    n, box, eps = 96, 4.4, C2 ** -.5
    g = (np.arange(n) - n / 2) * box / n
    x = np.stack(np.meshgrid(g, g, g, indexing="ij"))
    r = np.sqrt((x ** 2).sum(0)) + 1e-300
    k = 2 * pi * np.fft.fftfreq(n, box / n)
    k[n // 2] = 0
    kk = np.stack(np.meshgrid(k, k, k, indexing="ij"))
    y = np.clip(r - 1, 0, 1)                                       # chi and alpha again, written so that rounding does no harm
    cut = sum(comb(JOIN + i, i) * y ** i for i in range(JOIN + 1)) * (1 - y) ** (JOIN + 1)
    al = np.where(r < 1, (1 - np.minimum(r, 1) ** 2) ** (JOIN + 1), 0) * (1 + float(alpha[2] + JOIN + 1) * r ** 2)
    grad = lambda v: np.stack([np.fft.ifftn(1j * kk[i] * np.fft.fftn(v, axes=(1, 2, 3)), axes=(1, 2, 3)).real for i in range(3)])
    spin = lambda q: np.stack([q[1, 2] - q[2, 1], q[2, 0] - q[0, 2], q[0, 1] - q[1, 0]])
    a = al * np.stack([-x[1], x[0], 0 * r])
    M = spin(grad(cut / 3 * np.stack([x[1] * x[2], -2 * x[0] * x[2], x[0] * x[1]])))
    ga, gm = grad(a), grad(M)
    wa, wm = spin(ga), spin(gm)
    three = lambda u, q, v: np.einsum("ixyz,ijxyz,jxyz->xyz", u, q, v)           # v . (u . grad) of the motion with slopes q
    d1 = three(wa, gm, wa) + three(wm, ga, wa) + three(wa, ga, wm)
    d2 = three(wm, gm, wa) + three(wa, gm, wm) + three(wm, ga, wm)
    d3 = three(wm, gm, wm)
    cell, w, U = (box / n) ** 3, wa + eps * wm, a + eps * M
    size_of = lambda d: abs(d).sum() * cell
    left_over = max(abs(d.sum()) * cell / size_of(d) for d in (d2, d3))
    turned = abs(three(wa, ga, wa)).sum() * cell / size_of(d1)
    return (size_of(eps * d1 + eps ** 2 * d2 + eps ** 3 * d3), (np.sqrt((U ** 2).sum(0)) * (w ** 2).sum(0)).sum() * cell,
            d1.sum() * cell, left_over, turned)


STR0, MOV0, S1, LEFT, TURNED = trace_of_stretching()
TRACE = ZOOM * STR0 / MOV0                                     # Str/Mov for the whirl made ZOOM times smaller, (3.30b)


def give(p, src, dst, out):
    """Copy src hands energy to copy dst for the time TAU/mu[dst or src]^2. Appends (dt, p, p', larger mu) to out."""
    top = mu[dst] if dst - src > 1 else mu[src]
    T = TAU / top ** 2
    t = S * T
    pt = p[None, :] * np.exp(-R * mu ** 2 * t[:, None])
    dp = -R * mu ** 2 * pt
    fade = np.exp(-R * mu[dst] ** 2 * t)
    gain = PP * fade * K2
    pt[:, dst] += gain
    dp[:, dst] += -R * mu[dst] ** 2 * gain + PP * fade * DK2 / T
    flux = PP * fade * DK2 / T / mu[dst]                       # energy handed over per unit of time
    w = np.exp(R * mu[src] ** 2 * t)
    lost = mu[src] * np.cumsum(flux * w) * T / len(S)
    lost -= mu[src] * flux * w * T / len(S) / 2
    pt[:, src] -= lost / w
    dp[:, src] += R * mu[src] ** 2 * lost / w - mu[src] * flux
    out.append((np.full(len(S), T / len(S)), pt, dp, np.full(len(S), top)))
    end = p * np.exp(-R * mu ** 2 * T)
    end[dst] += PP * np.exp(-R * mu[dst] ** 2 * T)
    end[src] -= mu[src] * (flux * w).sum() * T / len(S) * np.exp(-R * mu[src] ** 2 * T)
    return end


def friction(p, T, out, top):
    """Nobody gives anything for the time T. Times are close together near the start, where the zero was."""
    y = np.geomspace(1e-9, 1, 401)
    t = T * (y[1:] + y[:-1]) / 2
    pt = p[None, :] * np.exp(-R * mu ** 2 * t[:, None])
    out.append((T * np.diff(y), pt, -R * mu ** 2 * pt, np.minimum(top, t ** -.5)))
    return p * np.exp(-R * mu ** 2 * T)


def history(zeros):
    """The history of Theorem 1b with this many zeros. Passing on without end is cut at the last copy we keep."""
    out, p = [], np.zeros(COPIES)
    p[:KK], p[KK] = 1, PP
    last = COPIES - 1
    for j in range(KK, last if zeros else KK + 15):
        p = give(p, j, j + 1, out)
    top = mu[last] if zeros else mu[KK + 15]
    for i in range(1, zeros):
        p = friction(p, 1 / mu[KK + i] ** 2, out, top)
        p = give(p, i, KK + i, out)
        for j in range(KK + i, last):
            p = give(p, j, j + 1, out)
    friction(p, 1 / mu[KK] ** 2, out, top)
    return out


print("4. Theorem 1b: copies of one whirl, each 1.5 times finer than the one before, handing energy on")
report("the whirl: its stretching on a grid, against the exact value, eps J_1/2", f"{S1 / (float(swirl) * pi / 2) - 1:.1e}", "near 0", abs(S1 / (float(swirl) * pi / 2) - 1) < 2e-3)
report("the whirl: stretching with two or three parts from M", f"{LEFT:.1e}", "0", LEFT < 1e-6)
report("the whirl: |w.(w.grad)a| for the swirl alone", f"{TURNED:.1e}", "0 at every place", TURNED < 1e-3)
low, high, miss, turn, ladder, read, move, spin, e_top = np.inf, 0., 0., 0., np.zeros(TOP + 1), {}, {}, {}, {}
starts = []
for zeros in (0, 1, 2, 5, 20):
    energy, gone, first = None, 0., None
    read[zeros] = move[zeros] = spin[zeros] = e_top[zeros] = 0.
    for dt, p, dp, top in history(zeros):
        a = np.sqrt(np.maximum(p, 0))
        live = mu[None, :] <= top[:, None] * (1 + 1e-9)
        low, high = min(low, np.where(live, p, np.inf).min()), max(high, p.max())
        k_now, e_now = (p / mu).sum(1), (p * mu).sum(1)
        if energy is None:
            energy, first, e_start = k_now[0] + R * e_now[0] * dt[0] / 2, p[0], e_now[0]
        spent = gone + np.cumsum(R * e_now * dt) - R * e_now * dt / 2
        miss = max(miss, abs(k_now + spent - energy).max() / energy)
        gone += (R * e_now * dt).sum()
        e_top[zeros] = max(e_top[zeros], e_now.max() / e_start)
        near = live & (mu[None, :] >= top[:, None] / QQ ** 2)
        bottom = (np.where(near, a ** 3, 0) * mu ** 3).sum(1)
        need_g = (u1b[1] * (dp * mu).sum(1) + 2 * NU * u1b[2] * (p * mu ** 3).sum(1)) / (2 * s1b * bottom)
        turn = max(turn, abs(need_g).max())
        for n in range(1, TOP + 1):
            hn = (p * mu ** (2 * n - 1.)).sum(1)
            rate = (dp * mu ** (2 * n - 1.)).sum(1) / hn + NU * u1b[n + 1] / u1b[n] * (p * mu ** (2 * n + 1.)).sum(1) / hn
            ladder[n] = max(ladder[n], (rate / (u1b[1] * e_now) ** 2).max())
        da = np.where(a > 1e-12, abs(dp) / (2 * np.maximum(a, 1e-12)), 0)
        read[zeros] = max(read[zeros], (da / mu ** 3).sum(1).max())
        move[zeros] = max(move[zeros], ((abs(dp) / mu ** 2 + p).sum(1) / (a ** 3).sum(1)).max())
        spin[zeros] = max(spin[zeros], ((abs(dp) + p * mu ** 2).sum(1) / (a ** 3 * mu ** 2).sum(1)).max())
    starts.append(first)
same = all(np.allclose(x, starts[0], rtol=1e-12) for x in starts)
report("the numbers p_j of the copies in use, smallest", f"{low:.3f}", "above 0, (3.27)", low > .05)
report("the numbers p_j, largest", f"{high:.1f}", "limited, (3.27)", high < 60)
report("law 2: energy lost = friction, across every zero, largest miss", f"{miss:.1e}", "near 0", miss < 2e-3)
report("law 3: |g| times A, largest", f"{turn:.1e}", "limited, (3.29)", np.isfinite(turn) and turn < 1e7)
report(f"law 4, n = 1 .. {TOP}: what A^4 c_n has to be, largest", f"{ladder.max():.1e}", "limited, (3.30)", ladder.max() < 1e12)
for name, x in (("law 8: a reading's largest rate, over A max|grad phi|", read), ("law 9: moving energy, over the total of |v|^3", move),
                ("law 10: moving spin, over the total of |v||w|^2", spin)):
    report(name + ", 2, 5, 20 zeros", ", ".join(f"{x[i]:.0f}" for i in (2, 5, 20)), "doesn't grow", max(x[5], x[20]) < 1.01 * x[2])
print("  (In laws 8, 9 and 10 the small part that comes from the angles is left out. It gets smaller as A grows. So these")
print("   three lines test the handing on of energy and the friction, and not the whole of the three laws.)")
report("law 10: the stretching, 2 Str/Mov of the whirl, whatever A is", f"{2 * TRACE:.3f}", "at most 1/4, (3.30b)", 2 * TRACE <= .25)
report("E over its start: no zero, one zero cut at copy %d" % (COPIES - 1), f"{e_top[0]:.0e}, {e_top[1]:.0e}", "the second is larger", e_top[1] > 1e3 * e_top[0])
report("one start for all", str(same), "True", same)
t, dm = runs["one"][0], runs["one"][6]
old = [abs(dm[abs(t - Z1 + gap).argmin()]) for gap in (1e-2, 1e-4, 1e-6)]
report("for comparison, Theorem 1: that rate .01, .0001, .000001 before a zero", ", ".join(f"{x:.0e}" for x in old), "grows: law 8 is broken", old[2] > 50 * old[0])

print("All tests pass." if all(results) else f"{results.count(False)} of {len(results)} tests fail.")
sys.exit(not all(results))
