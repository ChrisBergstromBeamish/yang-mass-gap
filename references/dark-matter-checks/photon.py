"""Run python photon.py with Python 3.9+ and the standard library.

Reproduce "Can a photon ride on a dark wave?" and check its limiting cases.
This tests the proposed two-channel algebra, not the existence of a particle.
External input: Ehret et al., https://arxiv.org/pdf/1004.1313#page=6 ,
Table 1, magnet on, perpendicular polarisation, evacuated beam tubes.
"""
from cmath import exp, phase
from math import cos, cosh, factorial, fsum, hypot, isclose, pi, sin, sinh, sqrt, tanh


def check(actual, expected, tolerance=3e-12):
    if not isclose(actual, expected, rel_tol=tolerance, abs_tol=tolerance):
        raise AssertionError((actual, expected))


def echoes():
    rho = 0.5
    for n in range(17):
        theta = n * pi / 8
        field = sum((rho * exp(1j * theta))**j for j in range(60))
        intensity = 1 / ((1 - rho)**2 + 4*rho*sin(theta / 2)**2)
        check(abs(field)**2, intensity)
    contrast = ((1 + rho) / (1 - rho))**2
    check(contrast, 9)
    print(f"Echo from a mirror 1 m away: {2e9/299792458:.6g} ns")
    print(f"Peak to minimum intensity ratio: {contrast:g}")


def propagate(a, y, b, delta, length=1.0):
    """Exponentiate the traceless 2 x 2 generator for one uniform region."""
    half = delta / 2
    h = hypot(half, b)
    co = cos(h * length)
    sc = sin(h * length) / h if h else length
    return (co*a - 1j*sc*(-half*a + b*y),
            co*y - 1j*sc*(b*a + half*y))


def box_test():
    # Count the histories by their number of switches at phase match.
    for b in (0, 0.1, pi / 6, pi / 4, pi / 2, pi):
        a, y = propagate(1, 0, b, 0)
        paths = [(-1j*b)**n / factorial(n) for n in range(50)]
        check(abs(a - sum(paths[0::2])), 0)
        check(abs(y - sum(paths[1::2])), 0)
    for delta in (0, 1, 3, 15):
        for b in (0, pi / 6, pi / 2, pi):
            a, y = propagate(1, 0, b, delta)
            p = abs(y)**2
            check(abs(a)**2 + p, 1)
            if not b:
                check(p, 0)
            for dial in (0, pi/3, pi, 1.8*pi):
                # Compare both field directions. Detuning may move the fringe.
                missing = []
                for sign in (1, -1):
                    direct, stay_y = propagate(a, 0, sign*b, delta)
                    regen, other_y = propagate(0, y*exp(1j*dial), sign*b, delta)
                    check(abs(regen)**2, p**2)
                    check(abs(other_y)**2 + p**2 + (1-p), 1)
                    for v in (0, 0.35, 1):
                        # Resolve the record into components parallel and
                        # perpendicular to that left by the direct route.
                        seen = abs(direct+v*regen)**2 + (1-v*v)*abs(regen)**2
                        unseen = abs(stay_y+v*other_y)**2 + (1-v*v)*abs(other_y)**2
                        check(seen + unseen, 1)
                        if sign == 1 and delta == 0:
                            check(unseen, 2*p*(1-p)*(1+v*cos(dial)))
                        missing.append(unseen)
                for first, reversed_field in zip(missing[:3], missing[3:]):
                    check((first + reversed_field)/2, 2*p*(1-p))
    a, y = propagate(1, 0, pi/6, 0)
    fraction = abs(y)**2
    readings = [abs(propagate(a, sign*y, pi/6, 0)[0])**2 for sign in (1, -1)]
    readings.append(abs(propagate(0, y, pi/6, 0)[0])**2)
    for x, target in zip(readings, (0.25, 1, 1/16)):
        check(x, target)
    print(f"p = {fraction:g}. Light without screen at 0 and 180 degrees,"
          f" then with screen: {', '.join(f'{x:.4f}' for x in readings)}")


def variance_test():
    for probabilities in ([0.25], [0, 1], [0.05, 0.35, 0.57, 0.6, 0.99]):
        n = len(probabilities)
        mean = fsum(probabilities) / n
        variance = fsum((p-mean)**2 for p in probabilities) / n
        missing = fsum(2*p*(1-p) for p in probabilities) / n
        regeneration = fsum(p*p for p in probabilities) / n
        check(variance, regeneration - (regeneration + missing/2)**2)
        if missing > 2*(sqrt(regeneration) - regeneration) + 1e-14:
            raise AssertionError("Mean loss exceeded the bound.")
    check(2*(sqrt(1/16) - 1/16), 3/8)
    print(f"2010 ALPS limit, equal converters: p <= {sqrt(2.08e-25):.3g}")


def transmitted(energy, width):
    # U = 2, hbar = 1 and 2m = 1. At E = 1 the width equals x.
    x = width * sqrt(2 - energy)
    coefficient = (energy - 1) / sqrt(energy * (2 - energy))
    return 1 / (cosh(x) - 1j*coefficient*sinh(x))


def delay_test():
    for width in (0, 0.25, 1, 2, 3, 10):
        check(abs(transmitted(1, width))**2, cosh(width)**-2)
        eps = 1e-5
        delay = phase(transmitted(1+eps, width) /
                      transmitted(1-eps, width)) / (2*eps)
        check(delay, tanh(width), 2e-9)
        free = phase(exp(1j*width*(sqrt(1+eps)-sqrt(1-eps)))) / (2*eps)
        check(free, width/2, 2e-9)
    for width in (0, 1, 10):
        factor = abs(transmitted(1, width+1)/transmitted(1, width))**2
        print(f"Transmission multiplier from x = {width} to {width+1}: {factor:.6f}")


def thermal_test():
    for exponent in (0.25, 1, 3):
        q = exp(-exponent).real
        mean = fsum(n*(1-q)*q**n for n in range(250))
        check(mean, q/(1-q))
        for p in (0, 0.25, 1):
            # Two photon polarisations, only one coupled to the extra mode.
            check(((1-p)*mean + p*mean + mean)/(2*mean), 1)
            check(((1-p)*mean + mean)/(2*mean), 1 - p/2)


if __name__ == "__main__":
    echoes()
    box_test()
    variance_test()
    delay_test()
    thermal_test()
    print("All numerical checks passed.")
