"""NGC 3198: a dark cloud made only of the slow wave's own standing waves in the galaxy's gravity.
Usage: python -X utf8 standing_wave_cloud.py <folder with the *_rotmod.dat files> <test rest energy in 1e-22 eV> [out.npz]
Slow limit of the wave law: i d(chi)/dt = -(C^2/2 omega0) Laplacian(chi) + omega0 (f - 1) chi. Units kpc, km/s, suns. Needs NumPy.
The real rest energy is at least 3e-19 eV. Smaller test values keep the waves large enough to compute one by one.
"""
import os, sys, time
import numpy as np
t0 = time.time(); m22 = float(sys.argv[2]); G = 4.30091e-6
a = np.loadtxt(os.path.join(sys.argv[1], 'NGC3198_rotmod.dat'), comments='#'); r0, vo, ev, vg, vd, vb = a[:, :6].T
vis2 = vg * abs(vg) + .5 * vd * abs(vd) + .7 * vb * abs(vb)
# the cloud, set before looking at the speeds (galaxy_speeds.py, part 4)
M200, h, H0 = 5.0936e11, .674, .0674; rho_c = 3 * H0 ** 2 / (8 * np.pi * G); R200 = (3 * M200 / (800 * np.pi * rho_c)) ** (1 / 3)
c = 10 ** (.905 - .101 * np.log10(M200 * h / 1e12)); rs = R200 / c; m = lambda x: np.log1p(x) - x / (1 + x); rho_s = M200 / (4 * np.pi * rs ** 3 * m(c))
rho = lambda r: rho_s / ((r / rs) * (1 + r / rs) ** 2) / (1 + (r / R200) ** 2) ** 1.5   # smooth outer end beyond R200
g = np.geomspace(1e-3, 5e4, 8000)
seg = .5 * (4 * np.pi * g[1:] ** 2 * rho(g[1:]) + 4 * np.pi * g[:-1] ** 2 * rho(g[:-1])) * np.diff(g)
Md = np.concatenate([[0], np.cumsum(seg)]) + 2 * np.pi * rho_s * rs * g[0] ** 2
v2 = np.interp(g, r0, vis2); v2 = np.where(g < r0[0], vis2[0] * (g / r0[0]) ** 2, v2); v2 = np.where(g > r0[-1], vis2[-1] * r0[-1] / g, v2)
acc = v2 / g + G * Md / g ** 2                                             # visible and dark together
Phi = -(np.concatenate([np.cumsum((.5 * (acc[1:] + acc[:-1]) * np.diff(g))[::-1])[::-1], [0]]) + acc[-1] * g[-1]); Psi = -Phi   # C^2 (f - 1)
d2 = np.gradient(np.gradient(rho(g), Psi), Psi)
def share(E):
    """How much of the cloud sits at each energy so that the waves add up to rho (Eddington's inversion)."""
    o = np.zeros_like(E)
    for i, e in enumerate(E):
        if e > Psi[-1]:
            u = np.linspace(0, np.sqrt(e - Psi[-1]), 2500); y = np.interp(e - u * u, Psi[::-1], d2[::-1]); o[i] = 2 * np.sum(.5 * (y[1:] + y[:-1]) * np.diff(u))
    return np.maximum(o, 0) / (np.sqrt(8) * np.pi ** 2)
Eg = np.linspace(Psi[-1] * 1.01, Psi[0] * .9999, 1500); fg = share(Eg)
b = 19.171 / m22                                                           # C^2/omega0 in kpc km/s
dr = .8 * np.pi * b / np.sqrt(2 * Psi[0]); n = int(300. / dr); i = np.arange(1, n + 1); r = dr * i; ph = np.interp(r, g, Phi)
I, J = np.meshgrid(i, i, indexing='ij')
with np.errstate(divide='ignore'): T = (-1.) ** (I - J) * (2. / (I - J) ** 2 - 2. / (I + J) ** 2)
T[i - 1, i - 1] = np.pi ** 2 / 3 - 1 / (2. * i ** 2); T *= .5 * b * b / dr ** 2
lmax = int(np.max(np.sqrt(np.maximum(-2 * ph, 0)) * r) / b)
blocks = [(l, 1) for l in range(31)]; l = 31; s = max(1, 2 * (lmax // 110) + 1)   # beyond l = 30 the middle l stands for an odd block
while l <= lmax: blocks.append((l + s // 2, s)); l += s
den = np.zeros(n); waves = 0
for l, s in blocks:
    E, U = np.linalg.eigh(T + np.diag(ph + .5 * b * b * l * (l + 1) / r ** 2)); k = E < ph[-1]
    if not k.any(): break
    den += s * (2 * l + 1) / (4 * np.pi) * (U[:, k] ** 2 / dr) @ (np.interp(-E[k], Eg, fg, left=0) * (2 * np.pi * b) ** 3) / r ** 2
    waves += s * (2 * l + 1) * int(k.sum())
Mw = np.concatenate([[0], np.cumsum(4 * np.pi * r ** 2 * den * dr)]); edge = np.concatenate([[dr / 2], r + dr / 2])
vw = np.sqrt(np.maximum(vis2 + G * np.interp(r0, edge, Mw) / r0, 0)); vc = np.sqrt(np.maximum(vis2 + G * np.interp(r0, g, Md) / r0, 0)); k = r0 > 2
R = lambda x: f'{np.sqrt(np.mean(x[k] ** 2)):.1f} rms, {abs(x[k]).max():.1f} largest'
print(f'test rest energy {m22}e-22 eV: about {waves:,} held standing waves, l up to {l}, {time.time() - t0:.0f} s')
print('  density of the waves / smooth cloud at 3, 5, 10, 20, 40 kpc:', [round(float(np.interp(x, r, den) / rho(x)), 3) for x in (3, 5, 10, 20, 40)])
print('  speeds beyond 2 kpc, km/s: waves - measured', R(vw - vo), '| waves - smooth cloud', R(vw - vc), '| smooth cloud - measured', R(vc - vo))
if len(sys.argv) > 3: np.savez(sys.argv[3], r=r0, v=vo, e=ev, vis=np.sqrt(np.maximum(vis2, 0)), w=vw)
