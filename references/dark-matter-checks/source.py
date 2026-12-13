"""Numerical checks for the static source and tidal examples.

Run python source.py with Python 3.9 or later. No external packages.
For the radial examples set G = M = b = c = 1. The grid test below
is an independent finite-dimensional check of the variational signs.
Numerical examples do not prove the maximum principle or uniqueness.
"""
from math import cos, exp, fsum, hypot, isclose, log, pi, sin, sqrt


def check(x, y, tol=3e-10):
    if not isclose(x, y, rel_tol=tol, abs_tol=tol):
        raise AssertionError(f"{x:.14g} differs from {y:.14g}")


def integral(f, left, right, steps=2000):
    h = (right-left)/steps
    body = fsum((4 if j % 2 else 2)*f(left+h*j) for j in range(1, steps))
    return h*(f(left)+body+f(right))/3


def first(f, x, h=0.0004):
    return (f(x-2*h)-8*f(x-h)+8*f(x+h)-f(x+2*h))/(12*h)


def second(f, x, h=0.0015):
    return (-f(x-2*h)+16*f(x-h)-30*f(x)+16*f(x+h)-f(x+2*h))/(12*h*h)


def tides(potential, r):
    # Cartesian Hessian at (r,0,0), so this also works right at the centre.
    along = second(lambda x: potential(abs(x)), r)
    across = second(lambda y: potential(hypot(r, y)), 0)
    return along, across, along + 2*across


def controls():
    # Direct integration over a unit-mass shell of radius one.
    for r in (0, 0.22, 0.6, 1.6, 4):
        g = integral(lambda u: (r-u)/(1+r*r-2*r*u)**1.5, -1, 1, 4000)/2
        check(g, 0 if r < 1 else 1/(r*r))
    for r in (0.8, 1, 1.7, 4):
        a, b, s = tides(lambda x: -1/x, r)
        check(a, -2/r**3, 3e-9)
        check(b, 1/r**3, 3e-9)
        check(s, 0, 3e-9)
        # Phi = log(r) describes unit circular speed in the chosen units.
        check(tides(log, r)[2], 1/r**2, 3e-9)
    print("Shell, vacuum tides and flat rotation curve checked.")


def plummer():
    def phi(r):
        return -1/hypot(1, r)

    def g(r):
        return r/(1+r*r)**1.5

    def shell_mass(r):
        return 3*r*r/(1+r*r)**2.5

    peak = 1/sqrt(2)
    for r in [j/100 for j in range(401)] + [peak]:
        d = 1+r*r
        a, b, total = tides(phi, r)
        check(first(phi, r), g(r))
        check(a, (1-2*r*r)/d**2.5, 3e-9)
        check(b, d**(-1.5), 3e-9)
        check(total, 3*d**(-2.5), 3e-9)
        if g(r) > g(peak) + 1e-14:
            raise AssertionError("Wrong peak location")
    check(first(g, peak), 0)
    check(g(peak), 2/(3*sqrt(3)))
    for r in (0, 0.01, peak, 1, 2, 4, 8):
        check(integral(shell_mass, 0, r), r*r*g(r))
    # Integrals to infinity use r = tan(t), after cancelling powers of cos(t).
    mass = integral(lambda t: 3*sin(t)**2*cos(t), 0, pi/2)
    coupling = integral(lambda t: -3*sin(t)**2*cos(t)**2, 0, pi/2)
    field = integral(lambda t: 0.5*sin(t)**4, 0, pi/2)
    check(mass, 1)
    check(field+coupling, coupling/2)
    check(field+coupling, -3*pi/32)
    print("Plummer radii 0 to 4 and exact peak checked.")
    print("At r = b, radial, transverse, and sum:", *(f"{x:.4f}" for x in tides(phi, 1)))
    print(f"Inward pull = {g(1):.4f}, density = {100/2**2.5:.2f}% of central density.")
    print(f"Mass = {mass:.9f}, field plus coupling = {field+coupling:.9f}.")


def substitution():
    # Test the chain rule even where the proposed source equation fails.
    # A second profile maps to 1 + 1/r, harmonic only off its singularity.
    for alpha in (-1.5, -0.3, 0.4, 1.7):
        for r in (0.8, 1.3, 2.4):
            for kind, phi in enumerate((lambda s: -1/hypot(1, s),
                                         lambda s: -log(1+1/s)/alpha)):
                def u(s):
                    return exp(-alpha*phi(s))
                lap = tides(u, r)[2]
                rhs = u(r)*(alpha**2*first(phi, r)**2-alpha*tides(phi, r)[2])
                check(lap, rhs, 2e-8)
                if kind == 1:
                    check(lap, 0, 2e-8)
    print("Exponential substitution checked for both signs of the coefficient.")


def variation():
    """Unit grid with fixed zero endpoints and 4*pi*G = hbar = c = 1.

    One spatial direction suffices to test the convolution adjoint. A skew
    profile catches the error of applying the same kernel both ways.
    """
    size, m = 11, 1.3
    js = range(size)
    psi = [complex(cos(j), sin(0.4*j))/3 if 1 < j < size-2 else 0j for j in js]
    rho_b = [0.06 if j == 3 else 0 for j in js]

    def at(f, j):
        return f[j] if 0 <= j < size else 0

    def lap(f, j):
        return at(f, j-1) + at(f, j+1) - 2*f[j]

    def grad_cost(f):
        return fsum(abs(at(f, i+1)-at(f, i))**2 for i in range(-1, size))

    for weights in ({0: 1}, {-1: 0.1, 0: 0.3, 1: 0.6}):
        def convolve(f, sign):
            return [fsum(w*at(f, j-sign*l) for l, w in weights.items()) for j in js]

        def source(wave):
            dark = convolve([m*abs(z)**2 for z in wave], 1)
            return [rho_b[i]+dark[i] for i in js]

        def coupling(field, wave):
            return fsum(a*b for a, b in zip(field, source(wave)))

        def energy(field, wave):
            return (grad_cost(wave)/(2*m) + m*fsum(abs(z)**2 for z in wave)
                    + grad_cost(field)/2 + coupling(field, wave))

        rho = source(psi)
        check(fsum(rho)-fsum(rho_b), m*fsum(abs(z)**2 for z in psi))
        # Dirichlet Green function for the second difference.
        phi = [-fsum((1+min(i,j))*(size-max(i,j))*rho[j]/(size+1) for j in js)
               for i in js]
        check(grad_cost(phi)/2+coupling(phi, psi), coupling(phi, psi)/2)
        response = convolve(phi, -1)
        for i in js:
            check(lap(phi, i), rho[i])

            def perturbed(f, amount):
                return [z+amount if j == i else z for j, z in enumerate(f)]

            trial = [0.8*z for z in phi]
            check(first(lambda h: energy(perturbed(trial, h), psi), 0),
                  rho[i] - lap(trial, i))
            derivative = -lap(psi, i)/(2*m) + m*(1 + response[i])*psi[i]
            check(first(lambda h: energy(phi, perturbed(psi, h)), 0), 2*derivative.real)
            check(first(lambda h: energy(phi, perturbed(psi, 1j*h)), 0), 2*derivative.imag)
    print("Source, reversed response kernel and half-weight binding checked.")


if __name__ == "__main__":
    controls()
    plummer()
    substitution()
    variation()
