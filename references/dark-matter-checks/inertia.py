"""Numerical checks for 'How can a wave with no what have mass?'

Run python inertia.py with Python 3.9 or later. Standard library only.
The tests check the specified examples, not the existence of a new field.
"""
from math import cos, fsum, hypot, isclose, pi, sin, sqrt, tau


def check(actual, expected, rel_tol=3e-11, abs_tol=3e-13):
    if not isclose(actual, expected, rel_tol=rel_tol, abs_tol=abs_tol):
        raise AssertionError(f"{actual:.15g} differs from {expected:.15g}")


def row():
    """Dimensionless a = c = 1. Work directly with the two bond energies."""
    n = 40
    for b in (0, 1 / 16, 1 / 4):
        a = 1 + b
        x = [sin(1.71*j) + 0.3*cos(j*j) for j in range(n)]
        energy = fsum(a*(x[j]-x[j-1])**2 + b*(x[j]+x[j-1])**2 for j in range(n))
        check(energy, fsum((x[j]-x[j-1])**2 + 4*b*x[j]**2 for j in range(n)))
        for mode in range(n//2 + 1):
            k = tau * mode/n
            x = [cos(j*k) for j in range(n)]
            w = 2*hypot(sqrt(b), sin(k/2))
            for j in range(n):
                neighbours = x[j-1] + x[(j+1) % n]
                force = -a*(2*x[j]-neighbours) - b*(2*x[j]+neighbours)
                check(force, -(w*w)*x[j])
            if w:
                def freq(q):
                    return 2*hypot(sqrt(b), sin(q/2))
                h = 1e-5
                check((freq(k+h)-freq(k-h))/(2*h), sin(k)/w, 1e-7, 1e-10)
            elif k or b:
                raise AssertionError("Unexpected zero mode")
    print("Row: 63 mode and stiffness combinations, including both uniform cases.")


def oscillator():
    """Integrate P dq over a cycle. Compare action shares at fixed energy."""
    energy, steps = 1.7, 600
    actions = []
    for w in (2.7, 5.4):
        integral = 0
        for j in range(steps):
            phase = tau*j/steps
            q, p = sqrt(2*energy)*cos(phase)/w, -sqrt(2*energy)*sin(phase)
            check((p**2 + w*w*q*q)/2, energy)
            integral += p*p * tau/(w*steps)  # P dq = P q_dot dt
        actions.append(integral/tau)
        check(actions[-1], energy/w)
    check(actions[0]/sum(actions), 2/3)
    print("Action: lower mode has 2/3 of the total at equal energy.")


def drift():
    """Separate the rest energy from the response to a change of momentum."""
    e0 = 3
    for speed in (1, 1.7):
        def energy(p):
            return hypot(e0, speed*p)
        h = 2e-4
        curvature = (energy(h) + energy(-h) - 2*energy(0))/h**2
        m = e0/speed**2
        check(1/curvature, m, 1e-7)
        for p in (0, 0.01, 0.4, 1.2):
            kinetic = energy(p) - e0
            check(p*p/(2*m) - kinetic, kinetic*kinetic/(2*e0))
    print("Drift: changed the gradient speed, preserving the uniform release.")


def size():
    """Use the eigenvector equation to compute the internal probability."""
    def lower(r, slope=0.0):
        i, g = 2/r, 2 + slope*(r-1)
        d = hypot(5-i, 2*g)
        e = (i+5-d)/2
        v = (e-i)/g  # unnormalised vector (1, v)
        check(g+5*v, e*v)
        prob = 1/(1+v*v)
        check(prob, (1+(5-i)/d)/2)
        return e, prob
    e1, p1 = lower(1)
    e2, p2 = lower(2)
    check(e1, 1)
    check(p1, 0.8)
    check(e2, 3-2*sqrt(2))
    check(p2, (1+1/sqrt(2))/2)
    h = 1e-5
    for slope in (-3, -2, -1, 0):
        de = (lower(1+h, slope)[0]-lower(1-h, slope)[0])/(2*h)
        check(de, -1.6-0.8*slope, abs_tol=4e-10)
    print(f"Double radius: E = {e2:.9f}, internal share = {100*p2:.6f}%.")


def beats():
    """Check cross terms, including the fast term, from the real field."""
    a, b, w0, c = 1.4, 0.17, 1.3, 2
    for k in (0.001, 0.31, 1.75):
        w = hypot(w0, c*k)
        d = w-w0
        t_pressure = pi/w0
        check(d*(d+tau/t_pressure), c*c*k*k)
        for t in (0, 0.3, 1.7, 10):
            r = w0*t
            q, qdot = a*cos(r), -a*w0*sin(r)
            pressure = (qdot**2-w0*w0*q*q)/2
            check(pressure, -0.5*a*a*w0*w0*cos(2*r))
            for x in (-0.73, 0.14, 2.6):
                angle = k*x - w*t
                y, ydot, grad = b*cos(angle), b*w*sin(angle), -b*k*sin(angle)
                def density(f, v, dx):
                    return (v*v + (c*dx)**2 + (w0*f)**2)/2
                mix = density(q+y, qdot+ydot, grad) - density(q, qdot, 0) - density(y, ydot, grad)
                slow = (w+w0)*cos(k*x-d*t)
                fast = (w0-w)*cos(k*x-(w+w0)*t)
                check(mix, a*b*w0*(slow+fast)/2)
    print("Clocks: pressure, fast and slow energy terms and beat identity checked.")


def example():
    """Convert from electron volts to SI. Use a Julian year and the IAU parsec."""
    c = 299792458
    hbar = 6.62607015e-34/tau
    ev = 1.602176634e-19
    kpc = 648000000*149597870700/pi
    myr = 1e6*365.25*86400
    w0 = 1e-22*ev/hbar
    k = 1e-3*w0/c
    w = hypot(w0, c*k)
    delta = (c*k)**2/(w+w0)  # avoid cancellation
    check(delta*(delta + 2*w0), (c*k)**2, abs_tol=0.0)
    days = tau/(86400*w0)
    speed = c*c*k/(1000*w)
    spacing = tau/(k*kpc)
    beat = tau/(delta*myr)
    check(days, 478.7, rel_tol=1e-4)
    check(days/2, 239.3, rel_tol=2e-4)
    check(speed, 300, rel_tol=1e-3)
    check(spacing, 0.402, rel_tol=5e-4)
    check(beat, 2.62, rel_tol=5e-4)
    print(f"Field period = {days:.6f} d, pressure period = {days/2:.6f} d.")
    print(f"Group speed = {speed:.6f} km/s, spacing = {spacing:.9f} kpc, beat = {beat:.9f} Myr.")


if __name__ == "__main__":
    row()
    oscillator()
    drift()
    size()
    beats()
    example()
