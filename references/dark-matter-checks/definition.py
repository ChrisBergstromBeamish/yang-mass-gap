"""Independent numerical check of the lossless three-mode receiver.

Run with Python 3, using only the standard library. The integrator takes
constant physical time steps in the original three complex equations.
It uses neither the cubic identity nor the closed-form solution.
"""

from math import cos, hypot, pi, sin


def derivative(v, delta, g):
    d, b, r = v
    return -1j * delta * b, -1j * (delta * d + g * r), -1j * g * b


def advance(v, dt, delta, g):
    """One classical fourth-order Runge–Kutta step."""
    def displaced(k, amount):
        return tuple(x + amount * y for x, y in zip(v, k))

    a = derivative(v, delta, g)
    b = derivative(displaced(a, dt / 2), delta, g)
    c = derivative(displaced(b, dt / 2), delta, g)
    d = derivative(displaced(c, dt), delta, g)
    return tuple(x + dt * (w + 2*y + 2*z + u) / 6
                 for x, w, y, z, u in zip(v, a, b, c, d))


def solution(delta, g, t):
    omega = hypot(delta, g)
    f = (cos(omega*t) - 1) / omega**2
    return 1 + f*delta**2, -1j*delta*sin(omega*t)/omega, f*delta*g


def check(delta, g, steps=2048):
    omega = hypot(delta, g)
    dt = 2*pi / (omega*steps)
    v = (1+0j, 0j, 0j)
    error = 0.0
    for j in range(steps + 1):
        if j:
            v = advance(v, dt, delta, g)
        exact = solution(delta, g, j*dt)
        error = max(error, *(abs(x-y) for x, y in zip(v, exact)))
        assert abs(sum(abs(x)**2 for x in v) - 1) < 1e-11
        if j == steps//2:
            measured = abs(v[2])**2
            expected = 4 * (delta*g/(delta**2 + g**2))**2
            assert abs(measured - expected) < 1e-10
    assert error < 1e-10
    print(f"delta/g = {delta/g:7.3f}   peak = {measured:12.8%}   "
          f"max amplitude error = {error:.2e}")


if __name__ == "__main__":
    for ratio in (0, 0.01, 0.25, 1, -1, 1.5, 2):
        check(ratio, 1.0)
    check(2.0, 8.0)
