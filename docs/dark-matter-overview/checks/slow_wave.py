"""Checks for "A dark wave that stays with its galaxy". Usage: python -X utf8 slow_wave.py . Needs NumPy."""
import math
import numpy as np
C, G, hbar, eV, KPC, YEAR, SUN = 299792458.0, 6.6743e-11, 1.054571817e-34, 1.602176634e-19, 3.0856775814913673e19, 3.15576e7, 1.98847e30

print('1. A part of a wave that moves at C')
cross = 30 * KPC / C / YEAR; n = 1e10 / cross
print(f'  30 kpc takes {cross:,.0f} years, {n:,.0f} crossings in 10 billion years; half stays only if the loss per crossing is below 1 in {n / math.log(2):,.0f}')
print(f'  acceleration to turn it / acceleration of a star, (C/V)^2: V = 150 km/s {(C / 150e3) ** 2:,.0f}; 220 km/s {(C / 220e3) ** 2:,.0f}')

print('2. The rest frequency')
w0 = 3e-19 * eV / hbar
print(f'  3e-19 eV: {w0:.3e} rad/s, one full swing in {2 * math.pi / w0 / 3600:.2f} hours, C/omega0 = {C / w0:.3e} m')

print('3. A slow packet released at rest where a star falls with acceleration -a (units C = 1)')
def fall(a=2e-5, w0=6., width=12., T=600., dx=.05):
    """The wave law of section 1 along a line, with f = 1 + a x: q_tt = f^2 (f^2 q_x)_x - f^2 omega0^2 q."""
    x = np.arange(-160, 160 + dx / 2, dx); f = 1 + a * x; fh = f[:-1] + a * dx / 2; dt = .5 * dx
    q = np.exp(-x ** 2 / (4 * width ** 2)); qi = np.zeros_like(q)
    F = lambda q: f ** 2 * (np.concatenate([[0], np.diff(fh ** 2 * np.diff(q)) / dx ** 2, [0]]) - w0 ** 2 * q)
    # complex wave as two real ones, starting as exp(-i w t) with the same w everywhere: at rest
    u, ui = np.zeros_like(q), -w0 * q; t, c = [], []
    a1, a2 = F(q), F(qi); steps = int(T / dt)
    for i in range(steps):
        u += .5 * dt * a1; ui += .5 * dt * a2; q += dt * u; qi += dt * ui; a1, a2 = F(q), F(qi); u += .5 * dt * a1; ui += .5 * dt * a2
        if i % 200 == 0:
            p = q * q + qi * qi; t.append(i * dt); c.append((x * p).sum() / p.sum())
    t, c = np.array(t), np.array(c)
    return 2 * (c * t ** 2).sum() / (t ** 4).sum() / a
print(f'  {fall():+.3f} a')

print('4. Position and energy of one held standing wave: relative difference of the two densities (C/omega0)^2/(4 L^2)')
for L in (1., .001): print(f'  L = {L} kpc: {(C / w0 / (L * KPC)) ** 2 / 4:.1e}')

print('5. The shortest ripple that could grow, 16 pi G rho omega0^2 = C^4 k^4, when growth in matter began (1+z = 3400)')
H0 = 67.4e3 / (1e3 * KPC); rho = .265 * 3 * H0 ** 2 / (8 * math.pi * G) * 3401 ** 3
for e in (1e-22, 3e-19, 8e-18):
    w = e * eV / hbar; k = (16 * math.pi * G * rho * w * w) ** .25 / C; lam = 2 * math.pi / k
    print(f'  {e:.0e} eV: {lam / KPC * 1e3:.3g} pc, {4 / 3 * math.pi * (lam / 2) ** 3 * rho / SUN:.2g} suns')
print('6. Amounts: 0.1200/0.02237 =', round(.1200 / .02237, 3), '; starting displacement at 3e-19 eV', f'{1.3464e17 * (3e-19 / 1e-22) ** -.25:.3e} GeV')
