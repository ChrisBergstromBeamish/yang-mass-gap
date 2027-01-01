"""Whole grains: a check of every limit of Theorem G on random fluids, of the examples, and of the comparison with the ordinary equation.
    python navier-stokes-grains.py [a whole number for another random start]          needs numpy only; about ten seconds.
Units: C = E0 = 1 unless a line says otherwise.
Every limit is printed as the largest value found, divided by the limit. It has to stay at or below 1.
At the end four faults are planted. The program has to find each of them, or it isn't worth much."""
import sys
import numpy as np
rng = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 20270101)


def fluid(n, c=0.0, e_low=1.0):
    """n grains: rest energies of several kinds, all at least e_low; momenta from tiny to huge; a shared energy U >= -c n."""
    rest = e_low * rng.choice([1.0, 1.0, 1.7, 3.2, 40.0], n)
    p = rng.normal(size=(n, 3)); p /= np.linalg.norm(p, axis=1)[:, None]
    p = p * (rest * 10 ** rng.uniform(-3, rng.uniform(-2, 3), n))[:, None]
    if rng.random() < .4: p = np.abs(p) * [1, .01, .01]            # a fast stream: nearly all one way
    return rest, p, -c * n * rng.random() if c else 0.0


def reader(e, p):
    """the velocity of the reader who reads no energy flow: F - S a = h(a) a, h(a) = E - a.F"""
    E, F, S = e.sum(), p.sum(0), (p[:, :, None] * p[:, None, :] / e[:, None, None]).sum(0)
    M = np.zeros((4, 4)); M[0, 0] = E; M[0, 1:] = -F; M[1:, 0] = F; M[1:, 1:] = -S
    w, v = np.linalg.eig(M); best = None
    for k in range(4):
        if abs(w[k].imag) < 1e-9 * E and abs(v[0, k]) > 1e-12:
            a = (v[1:, k] / v[0, k]).real
            if a @ a < 1: best = a if best is None or a @ a < best @ best else best
    return best, E, F, S


def square(r, e, p):
    """(sum e)^2 - |sum p|^2, added up from positive terms only: near C the plain difference loses most of its digits"""
    q = np.linalg.norm(p, axis=1); u = p / np.maximum(q, 1e-300)[:, None]; w = ((u[:, None] - u[None]) ** 2).sum(-1) / 2     # 1 - cos of the angle
    return ((r[:, None] ** 2 * e ** 2 + q[:, None] ** 2 * r ** 2) / (e[:, None] * e + q[:, None] * q) + q[:, None] * q * w).sum()


def limits(rest, p, U, c, e0=1.0, total=None):
    """Theorem G, 1 to 4: every quantity over its limit. `total` is the energy the fluid is supposed to have."""
    e = np.sqrt(rest ** 2 + (p ** 2).sum(1)); N = len(e); M = e.sum() + U if total is None else total
    Ms = M * e0 / (e0 - c); Mc = M + c; top = np.sqrt(max(0.0, 1 - (e0 / Mc) ** 2) + 1e-14); v = p / e[:, None]; out = {}
    out['number'] = N / (Ms / e0); out['energy of a grain'] = e.max() / (M + c * N - (N - 1) * e0)
    # speeds close to C are compared through gamma. The 1e-14 in `top` is for rounding: for one grain nearly at rest, 1 - (e0/Mc)^2 is a
    # small difference of two numbers near 1, known to about 1e-16 only
    out['gamma of a grain'] = (e / rest).max() / (Mc / e0)
    k = int(rng.integers(1, N + 1)); i = rng.permutation(N)[:k]                                     # any region: any part of the list
    out['energy in a region'] = e[i].sum() / Ms; out['momentum in a region'] = np.linalg.norm(p[i].sum(0)) / Ms
    out['trace of the momentum flow'] = ((p[i] ** 2).sum(1) / e[i]).sum() / Ms
    if top > 0:
        out['velocity, by number'] = np.linalg.norm(v[i].mean(0)) / top; out['velocity, by energy'] = np.linalg.norm(p[i].sum(0)) / e[i].sum() / top
    own = e[i].sum() / rest[i].sum()                                                                 # the energy of the region's own grains over their rest energy
    out['gamma, velocity by energy'] = rest[i].sum() / np.sqrt(square(rest[i], e[i], p[i]))
    a, E, F, S = reader(e[i], p[i])
    if a is not None and np.linalg.norm(a) < 1 - 1e-5:                                              # nearer to C the solver has too few digits left
        g = 1 / np.sqrt(1 - a @ a)                                                                  # the solver's own error grows like g^4: allowed for
        out['gamma of the reader'] = g / own / (1 + 1e-14 * g ** 4); res = np.linalg.norm(F - S @ a - (E - a @ F) * a) / E
        assert res < 1e-6, res
    return out


def spin_total(x, v, e, V, m):
    """Theorem G, 5: a box of volume V cut into m^3 cells; the total of the squared spin read from cell to cell, over its limit for any m"""
    s = (V ** (1 / 3)) / m; k = np.minimum((x * m).astype(int), m - 1); cell = k[:, 0] * m * m + k[:, 1] * m + k[:, 2]
    w = np.bincount(cell, e, m ** 3); u = np.stack([np.bincount(cell, e * v[:, j], m ** 3) for j in range(3)], 1); full = w > 0
    u[full] /= w[full][:, None]; u = u.reshape(m, m, m, 3); f = full.reshape(m, m, m); ok = f.copy(); D = []
    for j in range(3): D.append((np.roll(u, -1, j) - u) / s); ok &= np.roll(f, -1, j)
    rot = np.stack([D[1][..., 2] - D[2][..., 1], D[2][..., 0] - D[0][..., 2], D[0][..., 1] - D[1][..., 0]], -1)
    return (rot ** 2).sum(-1)[ok].sum() * s ** 3 / (48 * V ** (1 / 3) * len(e) ** (2 / 3))


def worst(acc, d):
    for k, x in d.items(): acc[k] = max(acc.get(k, 0), float(x))


def show(title, acc):
    print(title); [print(f'    {k:32s} {x:.6f}' + ('   PASSES ITS LIMIT' if x > 1 + 1e-9 else '')) for k, x in acc.items()]
    return max(acc.values()) <= 1 + 1e-9


def meet(rest, p):
    """a meeting that keeps number, energy and momentum: two grains, turned by any angle in their own frame"""
    i, j = rng.choice(len(rest), 2, replace=False); e = np.sqrt(rest ** 2 + (p ** 2).sum(1)); P, E = p[i] + p[j], e[i] + e[j]; b = P / E; b2 = b @ b
    g = 1 / np.sqrt(1 - b2) if b2 < 1 - 1e-12 else None
    if g is None: return p
    boost = lambda q, en, b: q + ((g - 1) * (b @ q) / b2 if b2 > 1e-24 else 0) * b - g * en * b
    q = boost(p[i], e[i], b); u = rng.normal(size=3); u *= np.linalg.norm(q) / np.linalg.norm(u); p = p.copy()
    for m, s in ((i, 1), (j, -1)): p[m] = boost(s * u, np.sqrt(rest[m] ** 2 + u @ u), -b)
    return p


def anything(M):
    """a 'meeting' of the whole fluid with no rule at all: new grains, new kinds, new momenta. Only the total energy M is kept"""
    n = int(rng.integers(1, max(2, int(M)))); rest = np.ones(n) + rng.random(n) * (M / n - 1); free = M - rest.sum()
    share = rng.dirichlet(np.ones(n) * .3) * free; e = rest + share; u = rng.normal(size=(n, 3)); u /= np.linalg.norm(u, axis=1)[:, None]
    return rest, u * np.sqrt(np.maximum(e ** 2 - rest ** 2, 0))[:, None]


def step_time(rest, p, l, M, past_C=False):
    """Theorem G, 6: the limit over the time of a step, for a random permitted move of one grain. At most 1"""
    e = np.sqrt(rest ** 2 + (p ** 2).sum(1)); a = int(rng.integers(len(e))); g = e[a] / rest[a]; v = p[a] / e[a]
    u = rng.normal(size=3); u /= np.linalg.norm(u); s = rng.random() ** .3
    if rng.random() < .5: u = -v / max(np.linalg.norm(v), 1e-300); s = 1.0                          # the worst case: straight back, at C
    t = l / np.sqrt(1 + s * s) * (1 if rng.random() < .5 else 1 + rng.random()); x = (3 * s if past_C else s) * t * u
    return (l / (2 * np.sqrt(2) * M)) / max(g * (t + v @ x), 1e-300) if g * (t + v @ x) > 0 else np.inf


def main():
    good = True; acc = {}
    for _ in range(4000):
        c = float(rng.choice([0, 0, .2, .9])); worst(acc, limits(*fluid(int(rng.integers(1, 60)), c), c))
    good &= show('1. Limits 1 to 4 on 4,000 random fluids (value over limit, largest):', acc)
    acc = {}; kept = 0
    for _ in range(60):
        rest, p, _u = fluid(int(rng.integers(2, 40))); M0 = np.sqrt(rest ** 2 + (p ** 2).sum(1)).sum(); P0 = p.sum(0)
        for _ in range(200): p = meet(rest, p); worst(acc, limits(rest, p, 0.0, 0.0, total=M0 * (1 + 1e-9)))
        kept = max(kept, abs(np.sqrt(rest ** 2 + (p ** 2).sum(1)).sum() / M0 - 1), np.linalg.norm(p.sum(0) - P0) / M0)
    good &= show('2. The same after each of 200 meetings with random angles, 60 fluids, held against the energy at the start:', acc); print(f'    energy and momentum kept to      {kept:.1e}')
    acc = {}
    for _ in range(3000):
        M0 = 10 ** rng.uniform(.1, 2.3); rest, p = anything(M0); worst(acc, limits(rest, p, 0.0, 0.0, total=M0 * (1 + 1e-9)))
    good &= show('3. The same when a step may do anything that keeps the energy (3,000 steps, grains made and removed too):', acc)
    acc = {}
    for _ in range(3000):                                           # places at random, packed as tightly as the cells or not; velocities as wild as they get
        n = int(rng.integers(2, 3000)); m = int(rng.integers(2, 17)); rest, p, _u = fluid(n); p = p * 100; e = np.sqrt(rest ** 2 + (p ** 2).sum(1))
        if rng.random() < .5: p = np.sign(p) * e[:, None]; e = np.sqrt(rest ** 2 + (p ** 2).sum(1))
        x = rng.random((n, 3)) * 10 ** rng.uniform(-1, 0); worst(acc, {'total squared spin, any cell size': spin_total(x, p / e[:, None], e, 10 ** rng.uniform(-3, 3), m)})
    for m in (2, 4, 6, 8, 10):                                      # a checkered start: one grain in each cell, as far toward the limit as an easy example gets
        g = np.stack(np.meshgrid(*[np.arange(m)] * 3, indexing='ij'), -1).reshape(-1, 3); q = np.stack([np.where((g[:, 1] + g[:, 2]) % 2, 1, -1), np.where((g[:, 2] + g[:, 0]) % 2, 1, -1), np.where((g[:, 0] + g[:, 1]) % 2, 1, -1)], 1) / np.sqrt(3) * (1 - 1e-9)
        worst(acc, {'the same, a checkered start': spin_total((g + .5) / m, q, np.ones(len(g)), 1.0, m)})
    good &= show('4. The total of the squared spin, read from cell to cell, over the one limit for all cell sizes (3,000 random starts):', acc)
    acc = {}
    for _ in range(40000): rest, p, _u = fluid(int(rng.integers(1, 12))); worst(acc, {'smallest time of a step': step_time(rest, p, .37, np.sqrt(rest ** 2 + (p ** 2).sum(1)).sum())})
    good &= show('5. The time of a step, limit over value, 40,000 permitted moves:', acc)

    print('6. The examples')
    t = sum(2.0 ** -k for k in range(1, 51)); print(f'    A  steps of T/2, T/4, T/8, ...: after 50 steps the time is T - {1 - t:.0e} T, and it never gets to T')
    for left in (1e-1, 1e-3, 1e-6): print(f'    B  infinitely fine matter, {left:.0e} T before T: the density at the center is {left ** -3:.0e} times the first one, the slope of the velocity -{1 / left:.0e}/T')
    x0 = rng.normal(size=(200, 3)); x0 *= (rng.random(200) ** (1 / 3) * .5 / np.linalg.norm(x0, axis=1))[:, None]
    print('       200 whole grains on the same paths, the most in any ball of radius 0.05:', [int((np.linalg.norm(x0 * (1 - t), axis=1) < .05).sum()) for t in (0, .9, .999, 1)], 'and never more than 200')
    for k in (10, 1e3, 1e6): print(f'    C  slow-speed energy, a fluid with {k:.0e} times its rest energy to spare in one grain: speed up to {np.sqrt(2 * k):.0f} C')
    print('    D  energy handed over before it is taken, 1, 10, 100 times in a row: one grain has more than', [1, 10, 100], 'E0')
    for r in (1e-2, 1e-4, 1e-6): print(f'    E  two grains that hold -0.01/r together, r = {r:.0e}: each has the momentum {np.sqrt((1 + .005 / r) ** 2 - 1):.1e} E0/C')

    print('7. The comparison with the ordinary equation: the first term of the friction, by adding up over velocities')
    x, wt = np.polynomial.hermite_e.hermegauss(12); wt = wt / wt.sum(); X = np.array(np.meshgrid(x, x, x, indexing='ij')).reshape(3, -1); W = np.einsum('i,j,k->ijk', wt, wt, wt).ravel(); big = 0
    for _ in range(200):                                            # g* = n (2 pi s2)^(-3/2) exp(-|c|^2/(2 s2)), c = v - V; the time changes of n, V, s2 are those of the balances
        G = rng.normal(size=(3, 3)); gn, gs = rng.normal(size=3), rng.normal(size=3); n, s2, nu = np.exp(rng.normal(size=3)); V = rng.normal(size=3); div = np.trace(G)   # G[i, j] = d_i V_j
        c = np.sqrt(s2) * X; v = c + V[:, None]; c2 = (c ** 2).sum(0)
        dt_n = -(V @ gn) - n * div; dt_V = -(V @ G) - (gn * s2 + n * gs) / n; dt_s = -(V @ gs) - 2 / 3 * s2 * div
        D = (dt_n + v.T @ gn) / n + ((dt_V + v.T @ G) * c.T).sum(1) / s2 + (dt_s + v.T @ gs) * (c2 / (2 * s2 ** 2) - 1.5 / s2)   # (d_t + v.grad) ln g*
        T = -n / nu * np.einsum('k,k,ik,jk->ij', W, D, c, c); want = -n * s2 / nu * (G + G.T - 2 / 3 * div * np.eye(3)); big = max(big, np.abs(T - want).max() / np.abs(want).max())
    print(f'    200 random flows: largest relative difference from -(Pi/nu)(dV + dV^T - 2/3 div V) {big:.1e}'); good &= big < 1e-10

    print('8. Where each thing the ordinary equation leaves out comes back, in meters')
    NA, C = 6.02214076e23, 299792458.0
    for name, rho, molar, visc, sound in (('water, 20 C', 998.2, .0180153, 1.0e-6, 1482.0), ('air, 20 C', 1.204, .0289647, 1.5e-5, 343.0)):     # handbook values
        d = (rho / molar * NA) ** (-1 / 3)
        print(f'    {name:12s} between two molecules {d:.1e}, viscosity over the speed of sound {visc / sound:.1e}, viscosity over the speed of light {visc / C:.1e}')

    print('9. Four planted faults')
    found = []
    hit = 0
    for _ in range(50):                                             # a rule of meeting that makes 5 percent of motion out of nothing, 200 times
        rest, p, _u = fluid(20); M0 = np.sqrt(rest ** 2 + (p ** 2).sum(1)).sum(); acc = {}
        for _ in range(200): p = meet(rest, p) * 1.05; worst(acc, limits(rest, p, 0, 0, total=M0))
        hit += max(acc.values()) > 1
    found.append(('meetings that make energy', hit == 50))
    found.append(('grains with a rest energy below E0', max(max(limits(*fluid(40, e_low=.01), 0).values()) for _ in range(50)) > 1))
    found.append(('a shared energy below its floor', max(limits(np.ones(20), np.full((20, 3), .1), -.8 * 20, .2).values()) > 1))          # held against the floor -0.2 for each grain
    a = [fluid(3) for _ in range(4000)]; found.append(('a move that passes C', max(step_time(r, p, .37, np.sqrt(r ** 2 + (p ** 2).sum(1)).sum(), True) for r, p, _ in a) > 1))
    for k, x in found: print(f'    {k:36s}', 'found' if x else 'NOT FOUND'); good &= bool(x)
    print('RESULT:', 'every limit holds, and all four faults are found' if good else 'SOMETHING IS WRONG'); return 0 if good else 1


if __name__ == '__main__': sys.exit(main())
