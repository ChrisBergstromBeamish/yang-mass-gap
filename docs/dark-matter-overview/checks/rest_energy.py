"""8.0e, section 3: the rest constant k0^2 = 1/(4 R_S^2) + 1/R_C^2 of the free wave law on the 16D geometry.
Metric of page 1.1: 2 tr(TiTj) = delta_ij, radii R_E, R_S, R_C. Speed C = 1 in all 15 directions. NumPy only."""
import math
import numpy as np
rng = np.random.default_rng(7)
lam = np.zeros((8, 3, 3), complex); k = 0
for a, b in ((0, 1), (0, 2), (1, 2)):
    lam[k][a, b] = lam[k][b, a] = 1; lam[k + 1][a, b] = -1j; lam[k + 1][b, a] = 1j; k += 2
lam[6] = np.diag([1, -1, 0]); lam[7] = np.diag([1, 1, -2]) / math.sqrt(3); G = lam / 2
def differences(v):                     # v: 8 color coordinates; the three differences of the phases of exp(i v.T)
    w = np.linalg.eigvalsh(np.tensordot(v, G, axes=(-1, 0)))
    return np.stack([w[..., 1] - w[..., 0], w[..., 2] - w[..., 1], w[..., 2] - w[..., 0]], -1)
sc = lambda x: np.sinc(x / (2 * np.pi))  # sin(x/2)/(x/2)
root_c = lambda v: np.prod(sc(differences(v)), -1)
root_s = lambda v: sc(np.linalg.norm(v, axis=-1))
def flat(F, v, h=1e-2):                 # flat Laplacian, fourth order
    out = 0
    for i in range(len(v)):
        e = np.zeros(len(v)); e[i] = h
        out += (-F(v + 2 * e) + 16 * F(v + e) - 30 * F(v) + 16 * F(v - e) - F(v - 2 * e)) / (12 * h * h)
    return out
print('A. SQUARE ROOT OF THE VOLUME the straight paths reach, against a flat space. Flat Laplacian over the function itself')
for name, F, n, want in (('spin,  units 1/R_S^2', root_s, 3, -.25), ('color, units 1/R_C^2', root_c, 8, -1.)):
    r = [flat(F, v) / F(v) for v in rng.normal(size=(6, n)) * .9]
    print(f'   {name}: six random points {np.round(r, 6)}, expected {want}')

print('B. WHAT STAYS BEHIND THE FRONT in 15 directions: (m/2 pi s)^7 J7(m s)/2, m^2 = b - k0^2, s^2 = (Ct)^2 - r^2')
def J(n, x):                            # Bessel function by its integral
    t = (np.arange(4000) + .5) * np.pi / 4000
    return np.cos(n * t - x * np.sin(t)).mean()
h = 1e-3; worst = 0
for m in (.7, 2.):                      # each pair of directions multiplies by (1/2 pi s) d/ds
    for s in (1.1, 2.3, 4.):
        g = lambda n, s: (m / (2 * math.pi * s)) ** n * J(n, m * s) / 2
        for n in range(7):
            d = (g(n, s - 2 * h) - 8 * g(n, s - h) + 8 * g(n, s + h) - g(n, s + 2 * h)) / (12 * h) / (2 * math.pi * s)
            worst = max(worst, abs(-d / g(n + 1, s) - 1))
print(f'   seven steps from 1 to 15 directions: largest relative difference {worst:.1e}')
print('   with m = 0 it is zero everywhere. With s = 1:', ', '.join(f'm = {m:g}: {(m/(2*math.pi))**7*J(7,m)/2:.1e}' for m in (1, 3, 5)))
print('   Spin space by itself (3 directions). A pulse of width 0.15 R_S after a time R_S/C: share of its square within 0.4 R_S of the start')
A = 2.; x = np.linspace(0, math.pi * A, 6001)[1:-1]; N = np.arange(1, 1200); Sx = np.sin(np.outer(N, x) / A)
u0 = np.sin(x / A) * np.exp(-(x / .15) ** 2); c = 2 / (len(x) + 1) * Sx @ u0
for name, b in (('b = 0        ', 0), ('b = 1/4R_S^2 ', .25), ('b = 1/2R_S^2 ', .5)):
    w = np.sqrt(np.maximum(N ** 2 / A ** 2 - 1 / A ** 2 + b, 0)); u = (c * np.cos(w * 1.)) @ Sx; print(f'   {name}: {(u[x<.4]**2).sum()/(u**2).sum():.1e}')

print('C. UNIFORM WAVE from its paths in all 15 directions. Mean of sqrt(volume) over the front of radius Ct,')
print('   against one wave of wave number k0 = sqrt(1/4R_S^2 + 1/R_C^2) averaged over the same front')
def wave_mean(x):
    s = t = 1.
    for n in range(1, 60): t *= -(x * x / 4) / (n * (n + 6.5)); s += t
    return s
M = 1_200_000
for rs, rc in ((1, 1), (.6, 1.7), (2, .8)):
    k0 = math.sqrt(1 / (4 * rs ** 2) + 1 / rc ** 2); y = rng.normal(size=(M, 15)); y /= np.linalg.norm(y, axis=1)[:, None]
    sp, co = np.linalg.norm(y[:, 4:7], axis=1) / rs, differences(y[:, 7:] / rc)
    for t in (3 / k0, 6 / k0):
        v = sc(sp * t) * np.prod(sc(co * t), -1)
        print(f'   R_S={rs}, R_C={rc}, Ct={t:.2f}: {v.mean():.5f} +- {v.std()/math.sqrt(M):.5f}, wave {wave_mean(k0*t):.5f}')

print('D. TURNS OF PHASE IN ONE FULL TRIP AT C, each space with its own part of the constant')
print('   spin,  trip 4 pi R_S, j = 0, 1/2, 1, 3/2, 2:  without', [round(2 * math.sqrt(j * (j + 1)), 4) for j in (0, .5, 1, 1.5, 2)], ' with', [round(2 * math.sqrt(j * (j + 1) + .25), 10) for j in (0, .5, 1, 1.5, 2)])
C2 = lambda a, b: (a * a + a * b + b * b + 3 * a + 3 * b) / 3
print('   color, trip 4 pi R_C, balanced waves (a,a), a = 0..4: without', [round(2 * math.sqrt(C2(a, a)), 4) for a in range(5)], ' with', [round(2 * math.sqrt(C2(a, a) + 1), 10) for a in range(5)])
print('   most other color waves do not close on that trip: (1,0)', round(2 * math.sqrt(C2(1, 0) + 1), 4), ' (3,0)', round(2 * math.sqrt(C2(3, 0) + 1), 4), ' but (1,10) does:', round(2 * math.sqrt(C2(1, 10) + 1), 4))

print('E. SIZES, hbar C = 0.1973269804 eV um')
hc = .1973269804; e = lambda s, c, y: math.sqrt((s + c * y) / (1 + y))
for y in (0, .25, 1, 4, 1e6): print(f'   (R_S/R_C)^2 = {y:g}: rest energies over the lowest neutral spin-1/2 wave: dark {e(.25,1,y):.3f}, spin 1 {e(2.25,1,y):.3f}, color octet {e(.25,4,y):.3f}')
print(f'   if that spin-1/2 wave is below 0.45 eV, R_S and R_C are each above {hc/.45:.4f} um. Without the constant R_S was above {hc*math.sqrt(.75)/.45:.3f} um')
print(f'   E0 above 3e-19 eV means 1/k0 below {hc*1e-6/3e-19/1.495978707e11:.2f} times the distance from the Earth to the Sun')
rr = rng.uniform(.2, 5, (2000, 2)); B2 = 2.25 / rr[:, 0] ** 2 + 1 / rr[:, 1] ** 2; D2 = .25 / rr[:, 0] ** 2 + 4 / rr[:, 1] ** 2
print(f'   measured spin-only B and color-only D give the uniform wave, (3B^2 + 8D^2)/35: largest difference {np.abs((3*B2+8*D2)/35/(.25/rr[:,0]**2+1/rr[:,1]**2)-1).max():.0e}')
