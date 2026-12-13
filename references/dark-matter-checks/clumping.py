"""Reproduce the Jeans and confinement examples with Python 3.9+.

Run python clumping.py. No third-party modules, data files or network calls.
All lengths are physical SI unless indicated. The two exercises have different
boundary conditions. The first subtracts a uniform background. The second is
an isolated, finite, constant-mass cloud with potential zero at infinity.
"""
from math import cos, cosh, erf, exp, fsum, isclose, log, pi, sin, sqrt

G = 6.67430e-11                 # m^3 kg^-1 s^-2
c = 299792458                  # m/s
hbar = 6.62607015e-34 / (2*pi) # J s
eV = 1.602176634e-19           # J
kpc = 648000000 * 149597870700 / pi
Myr = 1e6 * 365.25 * 86400
m = 1e-22 * eV/c**2
rho = 1e-21                    # kg/m^3
tau = 1/sqrt(4*pi*G*rho)
k0 = (16*pi*G*rho*m**2/hbar**2)**0.25


def check(x, y, tol=2e-10):
    if not isclose(x, y, rel_tol=tol, abs_tol=2e-14):
        raise AssertionError(f"{x} vs {y}")


def simpson(f, upper=14.0, n=6000):
    """Integrate a radial function in units of the Gaussian width."""
    step = upper/n
    middle = fsum((4 if i % 2 else 2) * f(i*step) for i in range(1, n))
    return (f(0) + f(upper) + middle)*step/3


def offset_shell(x):
    # Separation of independent 3-D unit Gaussians has per-axis variance 2.
    return x*x * exp(-x*x/4)/(2*sqrt(pi))


def sinc(x):
    return sin(x)/x if x else 1


def pair(x):
    # Multiply by 1/sigma for the dimensional potential kernel.
    return erf(x/2)/x if x else 1/sqrt(pi)


def overlap_checks():
    check(simpson(offset_shell), 1)
    for u in (0.0, 0.25, pi/4, 1.0, 2.0):
        # The independent radial transform integrates the actual offset density.
        check(simpson(lambda x: offset_shell(x)*sinc(u*x)), exp(-u*u))
    for x in (0.002, 0.03, 1.0, 3.0, 6.0):
        enclosed = erf(x/2) - x*exp(-x*x/4)/sqrt(pi)
        check(simpson(offset_shell, x), enclosed)
        deriv = (pair(x-1e-5)-pair(x+1e-5))/2e-5
        check(deriv, enclosed/x**2, 2e-7)
    check(simpson(offset_shell, 0.0001)/0.0001**3, 1/(6*sqrt(pi)), 2e-9)


def balance(k, sigma):
    return exp(-(sigma*k)**2) - (k/k0)**4


def k_jeans(sigma):
    lo, hi = 0, k0
    for _ in range(80):
        mid = (lo+hi)/2
        if balance(mid, sigma) > 0:
            lo = mid
        else:
            hi = mid
    return (lo+hi)/2


def amplitude(b, t):
    u = t*sqrt(abs(b))/tau
    return cosh(u) if b >= 0 else cos(u)


def integrate_linear_system(k, sigma, t, n=2000):
    # Linearised continuity and phase equations in physical seconds.
    # rhs propagates the density contrast and dimensionless phase separately.
    w = exp(-(k*sigma)**2/2)
    def rhs(d, phase):
        phi = -4*pi*G*rho*w*d/k**2
        return hbar*k**2*phase/m, -m*w*phi/hbar - hbar*k**2*d/(4*m)

    dt = t/n
    d, phase = 1, 0  # response per unit initial contrast
    for _ in range(n):
        a, b = rhs(d, phase)
        e, f = rhs(d+dt*a/2, phase+dt*b/2)
        g, j = rhs(d+dt*e/2, phase+dt*f/2)
        q, r = rhs(d+dt*g, phase+dt*j)
        d += dt*(a+2*e+2*g+q)/6
        phase += dt*(b+2*f+2*j+r)/6
    return d


def ripple_checks():
    k = 2*pi/(4*kpc)
    limit = 2*sqrt(log(k0/k))/k
    check(balance(k, limit), 0)
    check(k_jeans(limit)/k, 1)
    print(f"tau = {tau/Myr:.7f} Myr, k0 = {k0*kpc:.9f} / kpc")
    print(f"4 kpc instability requires sigma < {limit/kpc:.9f} kpc")
    print("sigma/kpc  lambda_J/kpc   |W|^2     balance    amplitude ratio at 100 Myr")
    for s in [0, 0.25, limit/kpc, 0.50, 1]:
        sigma = s*kpc
        kj = k_jeans(sigma)
        check(balance(kj, sigma), 0)
        check(4*log(k0/kj), (sigma*kj)**2)
        b = balance(k, sigma)
        a = amplitude(b, 100*Myr)
        check(a, integrate_linear_system(k, sigma, 100*Myr))
        print(f"{s:9.6f} {2*pi/(kj*kpc):12.7f} {exp(-(sigma*k)**2):10.7f}"
              f" {b:10.7f} {a:15.8f}")
    if not balance(k, 0.5*kpc) < 0 < balance(k, 0.25*kpc):
        raise AssertionError("4 kpc crossover")
    # For fixed physical sigma, the argument k*sigma scales as 1/a.
    # With rho proportional to a^-3 the unsmoothed dispersion ratio scales as 1/a.
    for scale in (0.1, 0.5, 1, 3):
        k0_a = (16*pi*G*(rho/scale**3)*m**2/hbar**2)**0.25
        check((k/scale/k0_a)**4, (k/k0)**4/scale)


def isolated_checks():
    sigma = 0.50*kpc
    M = 3*sqrt(2*pi)*hbar**2/(2*G*m**2*sigma)
    # Initially, the *envelope density* and the extra source profile each have
    # one-axis rms sigma. Direct pair averaging gives the softened self energy.
    kinetic = 3*hbar**2*M/(8*m**2*sigma**2)
    potential = -G*M**2/(2*sigma)*simpson(lambda x: offset_shell(x)*pair(x))
    check(potential, -G*M**2/(2*sqrt(2*pi)*sigma))
    energy = kinetic + potential
    check(energy, -G*M**2/(4*sqrt(2*pi)*sigma))
    D = 2*abs(energy)/(G*M**2)
    L = 4*sqrt(2*pi)*sigma
    share = (D-1/L)/(1/(sqrt(pi)*sigma)-1/L)
    check(share, 1/(4*sqrt(2)-1))
    # Pairs closer than L contribute at most 1/(sqrt(pi)*sigma), others 1/L.
    if not 0 < 1/L < D < 1/(sqrt(pi)*sigma):
        raise AssertionError("confinement bound outside its domain")
    print(f"Isolated cloud M = {M:.7e} kg, GM/(sigma c^2) = {G*M/(sigma*c*c):.7g}")
    print(f"Radius {L/kpc:.7f} kpc, guaranteed fraction >= {share:.9f}")


if __name__ == "__main__":
    overlap_checks()
    ripple_checks()
    isolated_checks()
    print("All numerical checks passed.")
