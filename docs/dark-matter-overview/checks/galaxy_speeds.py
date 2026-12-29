"""Orbit speeds of the SPARC galaxies against the slow dark wave.
Usage: python -X utf8 galaxy_speeds.py <folder with the *_rotmod.dat files> <SPARC_Lelli2016c.mrt>
Data: Lelli, McGaugh and Schombert, 10.5281/zenodo.16284118 (CC BY 4.0). Needs NumPy.
Light to energy: 0.5 for the disc and 0.7 for the bulge, in suns per solar light, the same for every galaxy.
"""
import os, sys
import numpy as np
rot, table = sys.argv[1], sys.argv[2]
KPC, SUN, G, C = 3.0856775814913673e19, 1.98847e30, 6.6743e-11, 299792458.0
H0 = 67.4e3 / (1e3 * KPC); h = .674
rho_c = 3 * H0 ** 2 / (8 * np.pi * G)

gal = {}
for line in open(table, encoding='utf-8', errors='replace'):
    p = line.split()
    if len(p) >= 18 and os.path.exists(os.path.join(rot, p[0] + '_rotmod.dat')):
        a = np.loadtxt(os.path.join(rot, p[0] + '_rotmod.dat'), comments='#', ndmin=2)
        r, v, e, vg, vd, vb = a[:, :6].T
        vis2 = vg * abs(vg) + .5 * vd * abs(vd) + .7 * vb * abs(vb)
        gal[p[0]] = dict(r=r, v=v, e=e, vis2=vis2, inc=float(p[5]), light=float(p[7]), HI=float(p[13]), Q=int(p[17]))
print('galaxies', len(gal), ' measured points', sum(len(g['r']) for g in gal.values()))

# the sample: quality 1 or 2, inclination 30 degrees or more, speed known to better than 10 %
R, V, VIS2, NAME = [], [], [], []
for n, g in gal.items():
    if g['Q'] < 3 and g['inc'] >= 30:
        k = (g['e'] / g['v'] < .1) & (g['vis2'] > 0)
        R += list(g['r'][k]); V += list(g['v'][k]); VIS2 += list(g['vis2'][k]); NAME += [n] * int(k.sum())
R, V, VIS2, NAME = map(np.array, (R, V, VIS2, NAME))
names = list(dict.fromkeys(NAME))
last = np.array([np.where(NAME == n)[0][-1] for n in names])
print('sample', len(names), 'galaxies,', len(R), 'points')
acc = lambda v2, r: v2 * 1e6 / (r * KPC)
g_seen, g_vis = acc(V ** 2, R), acc(VIS2, R)

def cloud_amount(suns_in_stars):
    """Amount of the dark cloud of a galaxy, from matching galaxy numbers to cloud numbers (Moster, Naab, White 2013, today)."""
    f = lambda x: np.log10(2 * .0351) + x - np.log10((10 ** (x - 11.590)) ** -1.376 + (10 ** (x - 11.590)) ** .608) - np.log10(suns_in_stars)
    a, b = 8., 16.
    for _ in range(80):
        m = (a + b) / 2
        if f(m) > 0: b = m
        else: a = m
    return 10 ** ((a + b) / 2)

def cloud_acc(r, M):
    """Acceleration of a cold cloud of amount M suns grown to today (Dutton and Maccio 2014)."""
    c = 10 ** (.905 - .101 * np.log10(M * h / 1e12))
    R200 = (3 * M * SUN / (800 * np.pi * rho_c)) ** (1 / 3) / KPC
    m = lambda x: np.log1p(x) - x / (1 + x)
    return G * M * SUN * m(r * c / R200) / m(c) / (r * KPC) ** 2, c, R200

curve = lambda g, a: g / (1 - np.exp(-np.sqrt(g / a)))
def constant_from(n):
    g = gal[n]; k = g['vis2'] > 0; r = g['r'][k]; gv = acc(g['vis2'][k], r)
    chi = lambda x: (((np.sqrt(curve(gv, 10 ** x) * r * KPC) / 1e3 - g['v'][k]) / g['e'][k]) ** 2).sum()
    a, b = -11., -9.
    for _ in range(80):
        c, d = a + .382 * (b - a), a + .618 * (b - a)
        if chi(c) < chi(d): b = d
        else: a = c
    return 10 ** ((a + b) / 2)

def report(label, g, leave_out=None):
    ratio = np.sqrt(g * R * KPC) / 1e3 / V
    k = NAME != leave_out if leave_out else np.ones(len(R), bool)
    l = [i for i in last if NAME[i] != leave_out]
    print(f'{label}: {k.sum()} points, spread in acceleration {np.sqrt(np.mean(np.log10(g_seen / g)[k] ** 2)):.3f} dex, middle speed ratio {np.median(ratio[k]):.2f}, '
          f'within 20 % {100 * np.mean(abs(ratio[k] - 1) < .2):.0f} %; outermost points of {len(l)} galaxies: middle ratio {np.median(ratio[l]):.2f}, within 20 % {100 * np.mean(abs(ratio[l] - 1) < .2):.0f} %, within 30 % {100 * np.mean(abs(ratio[l] - 1) < .3):.0f} %')

print('\n1. Visible matter alone, and with the grown cloud of slow dark waves. No number is chosen for any galaxy.')
report('visible only', g_vis)
g_grown = g_vis.copy()
for n in names:
    k = NAME == n; g_grown[k] += cloud_acc(R[k], cloud_amount(.5 * gal[n]['light'] * 1e9))[0]
report('visible + grown cloud', g_grown)
q = np.sqrt(g_grown[last] * R[last] * KPC) / 1e3 / V[last]
for label, k in (('above 200 km/s', V[last] > 200), ('all the others', V[last] <= 200)):
    print(f'  outermost points {label}: {k.sum()} galaxies, middle speed ratio {np.median(q[k]):.2f}, within 20 % {100 * np.mean(abs(q[k] - 1) < .2):.0f} %')
xs = np.linspace(.3, 4, 371); s = [np.sqrt(np.mean(np.log10(g_grown / curve(g_vis, x * 1e-10)) ** 2)) for x in xs]
print(f'acceleration scale of the grown clouds {xs[int(np.argmin(s))]:.2f}e-10 m/s^2, spread {min(s):.3f} dex')

print('\n2. One constant from one galaxy, then all the others.')
a1 = constant_from('NGC3198'); print(f'constant from NGC 3198: {a1:.3e} m/s^2'); report('the others', curve(g_vis, a1), 'NGC3198')
s = [np.mean(np.log10(g_seen / curve(g_vis, x * 1e-10)) ** 2) for x in xs]; x = xs[int(np.argmin(s))]
report(f'best single constant {x:.2f}e-10', curve(g_vis, x * 1e-10))
a2 = C * H0 / (2 * np.pi); report(f'C H0/2pi = {a2:.3e}, nothing chosen', curve(g_vis, a2))

print('\n3. A dark amount proportional to each source and to the distance (one length for all galaxies).')
ls = np.geomspace(.5, 100, 600); s = [np.sqrt(np.mean(np.log10(g_seen / (g_vis * (1 + R / l))) ** 2)) for l in ls]
print(f'best length {ls[int(np.argmin(s))]:.1f} kpc, spread {min(s):.3f} dex')

g = gal['NGC3198']; M = cloud_amount(.5 * g['light'] * 1e9); cg, c, R200 = cloud_acc(g['r'], M)
vis = .5 * g['light'] * 1e9 + 1.33 * g['HI'] * 1e9; r9 = g['r'][-1]
dark = (g['v'][-1] ** 2 - g['vis2'][-1]) * 1e6 * r9 * KPC / G / SUN
v = np.sqrt((acc(g['vis2'], g['r']) + cg) * g['r'] * KPC) / 1e3; k = g['r'] > 2
print(f"\n4. NGC 3198: visible {vis:.3e} suns, cloud {M:.3e} suns, c = {c:.2f}, R200 = {R200:.1f} kpc")
print(f"dark inside {r9} kpc from the measured speeds {dark:.3e} suns, {dark / vis:.2f} times the visible")
print(f"beyond 2 kpc: {k.sum()} points, difference {np.sqrt(np.mean((v - g['v'])[k] ** 2)):.1f} km/s rms, largest {abs((v - g['v'])[k]).max():.1f} km/s")
if len(sys.argv) > 3:
    np.savez(sys.argv[3], last_v=V[last], last_p=np.sqrt(g_grown[last] * R[last] * KPC) / 1e3, last_c=np.sqrt(curve(g_vis, a1)[last] * R[last] * KPC) / 1e3, names=np.array(names), last_b=np.sqrt(VIS2[last]))
