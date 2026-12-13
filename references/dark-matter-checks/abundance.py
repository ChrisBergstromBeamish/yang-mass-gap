"""Run python abundance.py with Python 3.9+. Standard library only.

The radiation background and the target density are inputs. The routine
checks the homogeneous solution and calibration, not a fit to sky data.
The three-ruler example uses physical wave numbers in a separate static box.
"""
from math import exp, gamma, hypot, isclose, log, pi, sqrt


def check(actual, expected, rel=2e-11, absolute=0.0):
    if not isclose(actual, expected, rel_tol=rel, abs_tol=absolute):
        raise AssertionError(f"{actual!r} versus {expected!r}")


# SI values and exact conversions shared by both exercises.
G = 6.67430e-11
c = 299792458
hbar = 6.62607015e-34/(2*pi)
eV = 1.602176634e-19
kpc = 648000000*149597870700/pi

# Natural units, with energies in eV and energy densities in eV^4.
mu_ref = 1e-22
Mbar = 2.435e18*1e9
H100 = (100000/(1000*kpc))*hbar/eV
Hr = H100*sqrt(4.18e-5)
target = 3*Mbar**2*H100**2*0.1200
C = 2**0.25*gamma(1.25)*sqrt(2/pi)


def integrate(step, stop=1000.0):
    """Solve f'' + 3f'/(2x) + f = 0 by fourth-order Runge-Kutta.

    Start away from the coordinate singularity. For the regular solution,
    the x^(2n) coefficient is -1/[2n(2n + 1/2)] times the preceding one.
    No Bessel functions or late-time normalisation enter the integration.
    """
    start = 0.01
    f = 1 - start**2/5 + start**4/90 - start**6/3510
    v = -2*start/5 + 4*start**3/90 - 6*start**5/3510
    n = round((stop-start)/step)
    h = (stop-start)/n

    def acc(x, f, v):
        return -f - 1.5*v/x

    for i in range(n):
        x = start + i*h
        a1 = acc(x, f, v)
        v2 = v + h*a1/2
        a2 = acc(x+h/2, f+h*v/2, v2)
        v3 = v + h*a2/2
        a3 = acc(x+h/2, f+h*v2/2, v3)
        v4 = v + h*a3
        a4 = acc(x+h, f+h*v3, v4)
        f += h*(v + 2*v2 + 2*v3 + v4)/6
        v += h*(a1 + 2*a2 + 2*a3 + a4)/6
    return f, v


def check_radiation_solution():
    check(C, 0.860040, absolute=5e-7)
    print("Radiation era")
    print(f"Analytic coefficient C = {C:.10f}")
    # x^(3/2)(f^2 + f'^2) tends to C^2 with O(1/x) oscillations.
    # For a faster test, u=x^(3/4)f satisfies u''+(1+3/(16x^2))u=0.
    # Its late amplitude hypot(u,u') approaches C with O(1/x^2) error.
    x = 1000.0
    amplitudes = []
    for h in (0.01, 0.005):
        f, v = integrate(h, x)
        energy = x**1.5*(f*f + v*v)
        amplitude = x**0.75*hypot(f, v + 0.75*f/x)
        print(f"step {h:.3f}, x = {x:g}, C estimate = {amplitude:.10f},"
              f" comoving energy / asymptote = {energy/C**2:.9f}")
        check(energy, C*C, rel=0.002)
        check(amplitude, C, rel=2e-7)
        amplitudes.append(amplitude)
    check(amplitudes[0], amplitudes[1], rel=2e-8)


def scale_at_one(mu):
    return sqrt(2*Hr/mu)


def density(mu, initial):
    return 0.5*(mu*initial*C)**2*scale_at_one(mu)**3


def displacement(mu, share):
    return sqrt(share*target/density(mu, 1))


def check_calibration():
    initial = displacement(mu_ref, 1)
    partial = displacement(mu_ref, 0.1)
    check(H100, 2.13312e-33, rel=2.5e-6)
    check(initial/1e9, 1.3464e17, absolute=0.00005e17)
    check(partial/1e9, 4.258e16, absolute=0.0005e16)
    check(scale_at_one(mu_ref), 5.252e-7, absolute=0.0005e-7)
    check(density(mu_ref, 2*initial)/target, 4)
    check(density(16*mu_ref, initial)/target, 4)
    check(density(mu_ref, partial/2)/target, 0.025)
    # Test all controller settings, including the zero field. The widget
    # evaluates power laws, while the calculation inverts the energy density.
    for q in range(-92, -75):
        mu = 10**(q/4)
        check(scale_at_one(mu), 5.251902795e-7*(mu_ref/mu)**0.5, rel=1e-8)
        for percent in range(101):
            fraction = percent/100
            inferred = displacement(mu, fraction)
            control = 1.34643927946e17*sqrt(fraction)*(mu_ref/mu)**0.25
            check(inferred/1e9, control, rel=1e-8)
            check(density(mu, inferred)/target, fraction)
            check(density(mu, inferred/2)/target, fraction/4)
    print(f"H100 = {H100:.10e} eV, reference density = {target:.10e} eV^4")
    print(f"At mu = {mu_ref:g} eV, a(mu*t=1) = {scale_at_one(mu_ref):.10e}")
    print(f"Initial field in GeV, 100% = {initial/1e9:.10e}, 10% = {partial/1e9:.10e}")
    # Numerical ratios only. The empirical inputs need an observational analysis.
    print(f"Approximate a_eq using Omega_m h^2 = 0.1430 is {4.18e-5/0.1430:.4g}")
    check(2e-20/mu_ref, 200)


def threshold(rho, mass, sigma):
    """Find the zero of the growth coefficient in SI units."""
    lower, upper = 0.0, (16*pi*G*rho*mass**2/hbar**2)**0.25
    for _ in range(90):
        k = (lower+upper)/2
        gravity = 4*pi*G*rho*exp(-(sigma*k)**2)
        dispersion = (hbar*k*k/(2*mass))**2
        if gravity > dispersion:
            lower = k
        else:
            upper = k
    return (lower+upper)/2


def slope(row1, row2):
    rho1, k1 = row1
    rho2, k2 = row2
    if not 0 < k1 < k2:
        raise ValueError("Expected increasing positive wave numbers")
    return log((rho2/rho1)*(k1/k2)**4)/(k2*k2 - k1*k1)


def check_rulers():
    print("Three physical thresholds")
    mass, sigma = mu_ref*eV/c**2, 0.5*kpc
    densities = (0.25e-21, 1e-21, 4e-21)
    table = [(1.12220, 5.5990), (1.49354, 4.2069), (1.92581, 3.2626)]
    rows = []
    for rho, (shown_k, shown_lambda) in zip(densities, table):
        k = threshold(rho, mass, sigma)
        rows.append((rho, k))
        wavelength = 2*pi/k/kpc
        check(k*kpc, shown_k, absolute=0.000005)
        check(wavelength, shown_lambda, absolute=0.00005)
        print(f"rho = {rho:.2e} kg/m^3, k = {k*kpc:.9f} / kpc, lambda = {wavelength:.9f} kpc")

    # Use full-precision first and second rows to predict the withheld third.
    first, second, third = rows
    s12 = slope(first, second)
    check(s12/kpc**2, 0.25)
    rho1, k1 = first
    recovered = hbar*k1**2*exp(s12*k1**2/2)/sqrt(16*pi*G*rho1)
    check(recovered, mass)
    predicted_k = threshold(third[0], recovered, sqrt(s12))
    check(predicted_k, third[1])
    s23 = slope(second, third)
    check(s12, s23)
    bad = slope(second, (third[0], 2*pi/(3*kpc)))
    check(bad/kpc**2, 0.0157, absolute=0.00005)
    local = [(r, threshold(r, mass, 0)) for r in densities]
    check(slope(*local[:2])/kpc**2, 0, absolute=1e-12)
    print(f"Recovered rest energy = {recovered*c**2/eV:.9e} eV, width = {sqrt(s12)/kpc:.6f} kpc")
    print(f"Predicted third wavelength = {2*pi/predicted_k/kpc:.8f} kpc")
    print(f"Slopes in kpc^2, S12 = {s12/kpc**2:.8f}, S23 = {s23/kpc**2:.8f},"
          f" S23 at 3.00 kpc = {bad/kpc**2:.8f}")


if __name__ == "__main__":
    check_radiation_solution()
    check_calibration()
    check_rulers()
    print("All numerical checks passed.")
