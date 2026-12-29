"""Checks for section 2 of "A dark wave that stays with its galaxy". Usage: python -X utf8 turning_paths.py . Needs NumPy.
All possible paths at speed C. In each step a path goes on with amplitude cos(th) or turns back with -i sin(th).
th = omega0 * eps, with eps the step on the local clock. C = 1 in parts 1 to 5."""
import itertools, math
import numpy as np

def turn(R, L, c, t): return c * R + t * L, t * R + c * L

print('1. Every path, one at a time, against the step rule')
th, n = .3, 14; c, t = math.cos(th), -1j * math.sin(th); each = {}
for s in itertools.product((1, -1), repeat=n):
    a, h, x = 1 + 0j, 1, 0
    for k in s: a *= c if k == h else t; h = k; x += k
    each[x, h] = each.get((x, h), 0) + a
R, L = np.zeros(2 * n + 3, complex), np.zeros(2 * n + 3, complex); R[n + 1] = 1
for _ in range(n): R, L = turn(R, L, c, t); R, L = np.roll(R, 1), np.roll(L, -1)
print(f'  {2 ** n:,} paths; largest difference {max(abs(v - (R if h == 1 else L)[x + n + 1]) for (x, h), v in each.items()):.1e}; total probability - 1 = {sum(abs(v) ** 2 for v in each.values()) - 1:.1e}')

print('2. The rate of a wave with wave number k, step 0.001')
for w0, k in ((5, 0), (5, 3), (5, 12), (0, 3)):
    e = 1e-3; M = np.diag([np.exp(-1j * k * e), np.exp(1j * k * e)]) @ np.array([[math.cos(w0 * e), -1j * math.sin(w0 * e)], [-1j * math.sin(w0 * e), math.cos(w0 * e)]])
    print(f'  turn rate {w0}, k = {k}: rate {max(-np.angle(np.linalg.eigvals(M)) / e):.4f}, sqrt(omega0^2 + k^2) = {math.hypot(w0, k):.4f}')

# A round wave in a round well. u = r q has a part going out and a part coming in. Light covers dr = f^2 dt.
s, a0 = .05, 1.
f = lambda r: np.sqrt(1 - s / np.sqrt(r * r + a0 * a0))
def well(w0, T, e, cells, width=.4, inside=3.):
    r = np.zeros(cells + 1)
    for i in range(cells): m = r[i] + .5 * e * f(r[i]) ** 2; r[i + 1] = r[i] + e * f(m) ** 2
    r = .5 * (r[1:] + r[:-1]); u = r * np.exp(-r ** 2 / (2 * width ** 2)) + 0j; u /= math.sqrt(2 * (abs(u) ** 2).sum()); O, I = u.copy(), u.copy()
    c, t = np.cos(f(r) * w0 * e), -1j * np.sin(f(r) * w0 * e); steps = round(T / e); share, ph, tm = [], [], []
    for j in range(steps + 1):
        if j % (steps // 10) == 0: p = abs(O) ** 2 + abs(I) ** 2; share.append(p[r < inside].sum()); total = p.sum()
        if j % 20 == 0: ph.append(np.vdot(u, O + I)); tm.append(j * e)
        O, I = turn(O, I, c, t); first = -I[0]; O = np.concatenate(([first], O[:-1])); I = np.concatenate((I[1:], [0]))
    return share, total, np.polyfit(tm, -np.unwrap(np.angle(ph)), 1)[0]
print('3. Share of the wave inside r = 3 at times 0, 4, 8, ... 40 (a wave at C crosses that radius in 3)')
for w0 in (0., 40.):
    sh, tot, rate = well(w0, 40., .004, 12000); print(f'  turn rate {w0:4.0f}:', ' '.join(f'{x:.4f}' for x in sh), f' total {tot:.12f}')
sh, tot, rate = well(40., 120., .004, 12000); print('  turn rate   40, at times 0, 12, 24, ... 120:', ' '.join(f'{x:.4f}' for x in sh))

print('4. The rate of the lowest held wave: all paths against the wave law of section 1')
def law(w0):
    """(f^2 / r^2) (r^2 f^2 q')' = (f^2 omega0^2 - omega^2) q, found by bisection on omega."""
    h = .0005; r = np.arange(1, 8001) * h; g = f(r) ** 2; gh = f(r + h / 2) ** 2 * (r + h / 2) ** 2
    def nodes(w):
        q0, q1, y = 1., 1., 0.; V = h * h * r * r * (w0 * w0 - w * w / g)
        y = V[0] * q1
        for i in range(len(r) - 1):
            q2 = q1 + y / gh[i]
            if q2 < 0: return True
            y += V[i + 1] * q2; q1 = q2
            if q1 > 1e200: return False
        return False
    lo, hi = w0 * f(0.), w0
    for _ in range(34):
        m = (lo + hi) / 2
        if nodes(m): hi = m
        else: lo = m
    return lo
for e in (.004, .002):
    rate = well(40., 40., e, int(24 / e))[2]; print(f'  step {e}: all paths {rate:.5f}')
print(f'  wave law            {law(40.):.5f}   (f omega0 at the middle {40 * f(0.):.5f}, omega0 40)')

print('5. Released at rest where a star falls with acceleration -C^2 dlnf/dx')
x = np.arange(-12, 12, .004); g = .002; F = np.exp(g * x)
for w0 in (20., 40.):
    R = np.exp(-x ** 2 / 2) + 0j; L = R.copy(); m = 2 * (abs(R) ** 2).sum(); c, t = np.cos(F * w0 * .004), -1j * np.sin(F * w0 * .004); T = 8.
    for j in range(round(T / .004)): R, L = turn(R, L, c, t); R, L = np.roll(R, 1), np.roll(L, -1)
    print(f'  turn rate {w0:.0f}: {-2 * (x * (abs(R) ** 2 + abs(L) ** 2)).sum() / m / T ** 2 / g:.3f} of the acceleration of a star')

print('6. What else could turn the wave, against the measured floor for the turn rate')
hbar, eV, C, G, AU, KPC, SUN = 1.054571817e-34, 1.602176634e-19, 299792458., 6.6743e-11, 1.495978707e11, 3.0856775814913673e19, 1.98847e30
w = 3e-19 * eV / hbar; print(f'  floor {w:.2e} per s: 1/omega0 = {1 / w / 60:.0f} minutes, C/omega0 = {C / w / AU:.1f} AU')
M, cc, rs = 5.09e11 * SUN, 8.95, 18.9 * KPC; y = 8 / 18.9; rho = M / (4 * math.pi * rs ** 3 * (math.log(1 + cc) - cc / (1 + cc))) / (y * (1 + y) ** 2)
j = math.sqrt(4 * math.pi * G * rho); H0 = 67.4e3 / (1e3 * KPC)
print(f'  gravity of the galaxy on a wave at C, at 150 km/s: (C/V)^2 = {(C / 150e3) ** 2:,.0f} times too weak')
print(f'  gravity of the dark waves on each other, NGC 3198 at 8 kpc, {rho:.1e} kg/m^3: at most sqrt(4 pi G rho) = {j:.1e} per s, {w / j:.1e} times too slow; it would take {w * w / (4 * math.pi * G):.0f} kg/m^3')
print(f'  causal boundary at C/H0: {H0:.1e} per s, {w / H0:.1e} times too slow')
print(f'  term left out in a galaxy, (C/omega0)/r at 1 kpc: {C / w / KPC:.1e}')

print('7. A wave with rest energy hbar times 40, and paths that turn at another rate')
W, e, wd, T = 40., .002, .5, 12.; x = np.arange(-14, 14, e); q0 = np.exp(-x ** 2 / (4 * wd ** 2)) + 0j; q0 /= math.sqrt((abs(q0) ** 2).sum())
def spread(w):
    R = q0 / math.sqrt(2); L = R.copy(); c, t = math.cos(w * e), -1j * math.sin(w * e)
    for j in range(round(T / e)): R, L = turn(R, L, c, t); R, L = np.roll(R, 1), np.roll(L, -1)
    p = abs(R) ** 2 + abs(L) ** 2; return math.sqrt(max((x * x * p).sum() / p.sum() - wd ** 2, 0))
def rest(w):
    M = np.array([[math.cos(w * e), -1j * math.sin(w * e)], [-1j * math.sin(w * e), math.cos(w * e)]]); return max(-np.angle(np.linalg.eigvals(M)) / e)
need = T / (2 * wd * W)
for r in (0., .5, .9, .99, 1., 1.01, 1.1, 2.):
    d = spread(r * W); print(f'  turn rate {r:4.2f} of E0/hbar: rate at rest {rest(r * W) / W:.3f}, spread {d / need:.3f} of the Schrodinger wave')
print('8. A turn rate that depends on place, omega0 / f^p by the local clock: acceleration against a star')
x = np.arange(-12, 12, .004); g = .002
for p in (-1., -.5, 0., .5, 1., 2.):
    w0 = 40.; F = np.exp((1 - p) * g * x); R = np.exp(-x ** 2 / 2) + 0j; L = R.copy(); m = 2 * (abs(R) ** 2).sum(); c, t = np.cos(F * w0 * .004), -1j * np.sin(F * w0 * .004); T2 = 8.
    for j in range(round(T2 / .004)): R, L = turn(R, L, c, t); R, L = np.roll(R, 1), np.roll(L, -1)
    print(f'  p = {p:4.1f}: {-2 * (x * (abs(R) ** 2 + abs(L) ** 2)).sum() / m / T2 ** 2 / g:+.3f}')
